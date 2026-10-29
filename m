From: "ARKHE Developer" <developer@arkhe.os>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] arkhe: isolate workspace sources and verify pinned builds
Date: Thu, 29 Oct 2026 21:26:43 +0000
Message-ID: <580690.patch.9c1d848c9b08@nixpkgs.nixlore.dev>
In-Reply-To: <580690@nixpkgs.nixlore.dev>
References: <580690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580690/commits/9c1d848c9b08ff7c9ac9b685c3f586717ed6d082
X-GitHub-Login: rafael-arkhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/arkhe-nix.yml               |   8 +-
 arkhe/README.md                               |  10 +-
 arkhe/docs/INTEGRATION-REVIEW.md              |   4 +-
 arkhe/docs/packages.md                        |  12 +-
 arkhe/docs/reproducibility.md                 | 124 ++++--------
 .../rust-1.96.0/content-addressing.log        |   5 +
 .../validation/rust-1.96.0/derivations.json   | 174 +++++++++++++++++
 .../validation/rust-1.96.0/flake-check.log    | Bin 0 -> 16005 bytes
 arkhe/docs/validation/rust-1.96.0/hashes.json |   5 +
 .../rust-1.96.0/loose-copy-flake-check.log    | Bin 0 -> 6875 bytes
 .../rust-1.96.0/machine-path-scan.json        |  29 +++
 .../docs/validation/rust-1.96.0/overlay.json  |  17 ++
 .../rust-1.96.0/rebuild-filtered-wasm.log     | Bin 0 -> 713 bytes
 arkhe/docs/validation/rust-1.96.0/rebuild.log |  14 ++
 .../docs/validation/rust-1.96.0/results.json  |  44 +++++
 .../rust-1.96.0/sdd-parser-smoke.log          |   0
 .../validation/rust-1.96.0/source-filter.json |  48 +++++
 .../validation/rust-1.96.0/source-hashes.json |  14 ++
 .../rust-1.96.0/tests-arkhe-core.log          |  96 ++++++++++
 .../rust-1.96.0/tests-arkhe-governance.log    | 164 ++++++++++++++++
 .../rust-1.96.0/tests-arkhe-kernel.log        | 179 ++++++++++++++++++
 .../validation/rust-1.96.0/tests-clippy.log   | 131 +++++++++++++
 .../rust-1.96.0/toolchain-version.log         |   1 +
 .../validation/rust-1.96.0/wasm-smoke.log     |   0
 arkhe/lib/workspace.nix                       |  35 +++-
 arkhe/pkgs/arkhe-verify-wasm.nix              |   2 +-
 arkhe/scripts/check-source-filter.py          |  47 +++++
 27 files changed, 1062 insertions(+), 101 deletions(-)
 create mode 100644 arkhe/docs/validation/rust-1.96.0/content-addressing.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/derivations.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/flake-check.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/hashes.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/loose-copy-flake-check.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/machine-path-scan.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/overlay.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/rebuild-filtered-wasm.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/rebuild.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/results.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/sdd-parser-smoke.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/source-filter.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/source-hashes.json
 create mode 100644 arkhe/docs/validation/rust-1.96.0/tests-arkhe-core.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/tests-arkhe-governance.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/tests-arkhe-kernel.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/tests-clippy.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/toolchain-version.log
 create mode 100644 arkhe/docs/validation/rust-1.96.0/wasm-smoke.log
 create mode 100755 arkhe/scripts/check-source-filter.py

diff --git a/.github/workflows/arkhe-nix.yml b/.github/workflows/arkhe-nix.yml
index 4bf99dcd8121..7d05b937f8a3 100644
--- a/.github/workflows/arkhe-nix.yml
+++ b/.github/workflows/arkhe-nix.yml
@@ -25,6 +25,10 @@ jobs:
       - name: Verificar snapshot
         run: python3 arkhe/scripts/validate-source.py
 
+      - name: Verificar isolamento das fontes
+        working-directory: arkhe
+        run: python3 scripts/check-source-filter.py
+
       - name: Avaliar sem construir
         working-directory: arkhe
         run: nix flake check --no-build --all-systems --no-update-lock-file -L
@@ -52,9 +56,9 @@ jobs:
         working-directory: arkhe
         run: nix flake check --no-update-lock-file --print-build-logs
 
-      - name: Reprodutibilidade de arkhe-verify
+      - name: Reprodutibilidade dos pacotes prioritários
         working-directory: arkhe
-        run: bash ./scripts/check-reproducibility.sh arkhe-verify
+        run: bash ./scripts/check-reproducibility.sh arkhe-verify-cli arkhe-verify-wasm arkhe-sdd-parser
 
   ca:
     name: conteúdo endereçado
diff --git a/arkhe/README.md b/arkhe/README.md
index 4299e4bc34d4..13f74f05ce90 100644
--- a/arkhe/README.md
+++ b/arkhe/README.md
@@ -12,6 +12,7 @@ builds reprodutíveis e suporte opt-in a derivações endereçadas por conteúdo
 | Reprodutibilidade bit-a-bit | `arkhe-verify`, `arkhe-verify-wasm`, `arkhe-sdd-parser`: `--rebuild` e `reproducible-*` idênticos na mesma máquina (hashes abaixo). A comparação host × VM registrada em [docs/INTEGRATION-REVIEW.md](docs/INTEGRATION-REVIEW.md) é da versão anterior (rustc do nixpkgs) e **não foi repetida** com a toolchain 1.96.0 |
 | Derivações CA | `arkhe-verify`: build CA com `ca=fixed:r:sha256:…`; mesmo `narHash` do build normal |
 | `flake.lock` | versionado; `nixpkgs` 31ecbac…, `rust-overlay` afcefd0…; conferir com `nix flake metadata` |
+| `arkhe-mmrd`, `arkhe-journald`, `arkhe-gate`, `arkhe-anchor`, `arkhe-prove` | **não existem como crates** neste monorepo; não há pacote para eles |
 
 `narHash` observados (x86_64-linux, 2026-10-29):
 
@@ -34,9 +35,8 @@ sistema de arquivos Linux, ou compare `narHash`/use as variantes CA.
 Num checkout git, arquivos novos só entram no flake depois de `git add`;
 para testar antes disso use `nix flake check path:$PWD`. O `.gitignore`
 global desta máquina ignora `lib/`: adicione `arkhe/lib` com `git add -f`.
-| `arkhe-mmrd`, `arkhe-journald`, `arkhe-gate`, `arkhe-anchor`, `arkhe-prove` | **não existem como crates** neste monorepo; não há pacote para eles |
 
-O workflow em `../.github/workflows/arkhe-nix.yml` repete os checks de build. As execuções locais no host e na VM, com seus hashes e logs, estão registradas em [docs/INTEGRATION-REVIEW.md](docs/INTEGRATION-REVIEW.md).
+O workflow em `../.github/workflows/arkhe-nix.yml` repete os checks de build. A rodada atual Rust 1.96.0 está registrada em [docs/validation/rust-1.96.0/results.json](docs/validation/rust-1.96.0/results.json). A rodada anterior com Rust 1.99.0 e VM está preservada em [docs/INTEGRATION-REVIEW.md](docs/INTEGRATION-REVIEW.md).
 
 ## O que este repositório entrega
 
@@ -142,9 +142,11 @@ cd arkhe
 
 # 1. Snapshot confere com o manifesto SHA-256
 python3 scripts/validate-source.py
+python3 scripts/check-source-filter.py
 
 # 2. Todos os pacotes, suítes de teste, clippy e as segundas construções
-nix flake check -L
+nix build .#arkhe-verify-cli .#arkhe-verify-wasm .#arkhe-sdd-parser
+nix flake check --no-update-lock-file -L
 
 # 3. Rebuild contra a saída já registrada no store (bit a bit)
 ./scripts/check-reproducibility.sh arkhe-verify arkhe-verify-wasm arkhe-sdd-parser
@@ -274,3 +276,5 @@ Apache-2.0. Ver [LICENSE](LICENSE).
 Veja [docs/INTEGRATION-REVIEW.md](docs/INTEGRATION-REVIEW.md). A raiz do fork Nixpkgs permanece independente.
 
 O pacote WASM usa `lld` e `wasm-bindgen-cli` do mesmo nixpkgs fixado. Inclui o módulo bruto `lib/arkhe-verify.wasm` e bindings Node.js `lib/arkhe_verify.js`. A nomenclatura não implica habilitação da camada PQC.
+
+A verificação do overlay consumidor e o teste de isolamento de fontes estão registrados em `docs/validation/rust-1.96.0/`. O probe altera apenas uma cópia temporária do snapshot; o checkout original permanece intacto. Também cobre projetos Cargo não declarados e arquivos gerados de wasm-bindgen.
diff --git a/arkhe/docs/INTEGRATION-REVIEW.md b/arkhe/docs/INTEGRATION-REVIEW.md
index 5017b8ba3cbf..e9ed27e2e465 100644
--- a/arkhe/docs/INTEGRATION-REVIEW.md
+++ b/arkhe/docs/INTEGRATION-REVIEW.md
@@ -1,4 +1,6 @@
-# Revisão e integração — 2026-10-29
+# Revisão histórica: Rust 1.99.0 — 2026-10-29
+
+Esta rodada corresponde ao commit `c52d666f1`, anterior à pinagem Rust 1.96.0 e ao parser SDD. Os resultados de VM abaixo são históricos. Para a configuração atual, veja [resultados Rust 1.96.0](validation/rust-1.96.0/results.json) e [como verificar](reproducibility.md). A reprodução em VM não foi repetida com Rust 1.96.0.
 
 A camada Arkhe reside em `arkhe/`, preservando o flake e os pacotes Nixpkgs na raiz. Use `nix build ./arkhe#arkhe-verify` ou `github:rafael-arkhe/nixpkgs-arkhe?dir=arkhe` após integrar a branch.
 
diff --git a/arkhe/docs/packages.md b/arkhe/docs/packages.md
index 8afe2f10b318..279781c31390 100644
--- a/arkhe/docs/packages.md
+++ b/arkhe/docs/packages.md
@@ -11,6 +11,16 @@ Todos os pacotes usam `lib/mk-arkhe-package.nix`, que fixa `--locked`,
 - É o pacote mais leve e o único com smoke test (`--help`) em `checks`.
 - Candidato natural à submissão no nixpkgs (`nixpkgs/by-name/ar/arkhe-verify`).
 
+## `arkhe-sdd-parser`
+
+- Crate: `governance/arkhe-sdd-parser`; binário: `arkhe-sdd-parser`.
+- Testes próprios em `checkPhase` e smoke test SDD para dois outputs CBOR idênticos.
+- Mesma toolchain Rust 1.96.0 fixada dos demais pacotes.
+
+## Bibliotecas como checks
+
+`tests-arkhe-core`, `tests-arkhe-kernel` e `tests-arkhe-governance` executam suas suítes com a toolchain fixada. O check de core exige execução não vazia de `golden_vectors`. `arkhe-verify-cli` é alias do pacote `arkhe-verify`.
+
 ## `arkhe-runtime`
 
 - Crate: `orchestration/arkhe-runtime`
@@ -75,7 +85,7 @@ Todos os pacotes usam `lib/mk-arkhe-package.nix`, que fixa `--locked`,
 
 ## `arkhe`
 
-- Metapacote `symlinkJoin` com os oito CLIs.
+- Metapacote `symlinkJoin` com os nove CLIs.
 - Não inclui o artefato WASM.
 
 ## O que não está aqui
diff --git a/arkhe/docs/reproducibility.md b/arkhe/docs/reproducibility.md
index 378bacd2b698..38ea186b3c82 100644
--- a/arkhe/docs/reproducibility.md
+++ b/arkhe/docs/reproducibility.md
@@ -1,102 +1,56 @@
 # Reprodutibilidade e endereçamento por conteúdo
 
-Este documento separa o que foi **implementado**, o que foi **observado** e o
-que **ainda não foi verificado**.
-
-## Mecanismos aplicados
-
-| Mecanismo | O que fixa | Onde |
-|---|---|---|
-| `inputs.nixpkgs` | versão do nixpkgs, rustc, binutils, stdenv | `flake.nix` + `flake.lock` versionado |
-| `cargoLock.lockFile` | cada crate por checksum registrado no `Cargo.lock` | `lib/mk-arkhe-package.nix` |
-| `cargoLock.allowBuiltinFetchGit = false` | impede dependência git não fixada | idem |
-| `--locked` | impede o Cargo de resolver versões novas | idem |
-| sandbox do Nix + `CARGO_NET_OFFLINE=true` | nenhuma rede durante o build | idem |
-| `SOURCE_DATE_EPOCH = 315532800` | timestamps embutidos | idem |
-| `RUSTFLAGS` com `--remap-path-prefix` | remove caminhos absolutos do binário | idem |
-| `CARGO_INCREMENTAL=0` | evita artefatos incrementais não determinísticos | idem |
-| `TZ=UTC`, `LC_ALL=C` | locale e fuso | idem |
-
-Além disso, o `src` local é filtrado (`default.nix`): `target/`, `node_modules/`,
-snapshots e binários de release não entram no store. Quando `src` é uma
-derivação (`fetchFromGitHub`/`fetchgit`), o filtro não se aplica — a fonte já é
-fixada por hash.
-
-## O que isso garante
-
-- Que o build não depende de rede, de versões flutuantes de crates ou de
-  caminhos da máquina.
-- Que o mesmo `flake.lock` + mesmo `src` produzem o mesmo derivado.
-- Que cada dependência de crate é verificada pelo checksum do `Cargo.lock`.
-
-## O que isso **não** garante
-
-- Igualdade bit-a-bit entre versões diferentes de `rustc`, `binutils`, `gcc` ou
-  `nixpkgs`. Reprodutibilidade é sempre **relativa a um lock**.
-- Que o resultado é idêntico entre `x86_64-linux` e `aarch64-linux` (não é, e
-  não se espera que seja).
-- Que o conteúdo é "prova de segurança". Reprodutibilidade prova consistência
-  de build, não ausência de vulnerabilidade.
-
-## Como verificar
+## Configuração atual: Rust 1.96.0
 
-```bash
-# 1. Reconstrói e compara o conteúdo produzido
-./scripts/check-reproducibility.sh arkhe-verify
+`flake.lock` fixa nixpkgs e rust-overlay por revisão e narHash. O rust-overlay fornece tarballs oficiais do compilador e das bibliotecas padrão, cada um com SHA-256 fixo. `lib/toolchain.nix` lê o canal exato de `source/rust-toolchain.toml` (1.96.0); o snapshot coincide com o arquivo do workspace original. A variante WASM usa o mesmo compilador com std de `wasm32-unknown-unknown`. O devShell e clippy usam os componentes declarados nesse arquivo.
 
-# 2. Emite proveniência (versão do Nix, locked rev, hash por pacote)
-./scripts/provenance.sh . arkhe-verify arkhe-sql-migrate
+Os pacotes usam `rustPlatform.buildRustPackage`, `cargoLock.lockFile` do snapshot e os checksums do `Cargo.lock` original. A compilação usa `--locked`, `--offline`, `CARGO_NET_OFFLINE=true` e sandbox. O download prévio de insumos fixados é separado da fase de compilação.
 
-# 3. Verifica o caminho endereçado por conteúdo (requer ca-derivations)
-./scripts/verify-content-addressing.sh arkhe-verify
-```
+`SOURCE_DATE_EPOCH=315532800`, `CARGO_INCREMENTAL=0`, `TZ=UTC`, `LC_ALL=C` e remapeamento de caminhos mantêm o ambiente explícito. Uma inspeção dos três artefatos prioritários confirmou ausência dos prefixos locais `/mnt/d/arkhe`, `/home/arkhen` e `D:\arkhe`.
+
+## Fonte por pacote
 
-Para uma afirmação forte, o mínimo é: `flake.lock` versionado, build em duas
-máquinas independentes, `nix hash path` igual nas duas, e o mesmo
-`nix path-info --json` para o fecho de dependências.
+`lib/workspace.nix` calcula o fecho de dependências `path`, incluindo build-dependencies e as dev-dependencies dos crates testados. Só o código desse fecho e fixtures de compilação declaradas entram no `src`. A descoberta parte dos membros explícitos do workspace e de suas dependências por caminho; projetos Cargo avulsos abaixo da raiz não são descobertos. Diretórios de build/ambiente e o `pkg/` gerado de wasm-bindgen são excluídos. Manifestos dos demais crates e o `Cargo.lock` compartilhado permanecem disponíveis para o resolver Cargo; alvos vazios desses crates são criados em `postPatch`, sem compilá-los.
 
-## Derivações endereçadas por conteúdo (CA)
+Mudanças no lock ou nos manifestos podem alterar o hash, pois afetam a resolução de dependências. Edições no código de um crate não usado não alteram o `src` nem a derivação do pacote. `scripts/check-source-filter.py` verifica isso alterando apenas uma cópia temporária de `arkhe-ask`: verifier, WASM e SDD permanecem idênticos, enquanto o controle positivo `arkhe-ask` muda. O probe também adiciona um projeto Cargo não declarado e altera um arquivo gerado do WASM, sem alterar os três alvos prioritários. O CI repete o probe.
 
-`contentAddressed = true` adiciona `__contentAddressed = true;` e
-`outputHashMode = "recursive";` ao derivado. Com a feature experimental
-`ca-derivations`, o caminho no store passa a ser derivado do conteúdo produzido,
-e não do hash das entradas.
+## Como verificar em WSL/Linux
 
-Consequências práticas:
+Abra o Ubuntu WSL e execute:
+
+```bash
+source ~/.nix-profile/etc/profile.d/nix.sh
+cd /mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe
+export NIX_CONFIG='experimental-features = nix-command flakes'
+python3 scripts/validate-source.py
+python3 scripts/check-source-filter.py
+nix build .#arkhe-verify-cli .#arkhe-verify-wasm .#arkhe-sdd-parser --no-update-lock-file
+nix flake check --no-update-lock-file -L
+./scripts/check-reproducibility.sh arkhe-verify-cli arkhe-verify-wasm arkhe-sdd-parser
+```
 
-- O endereço reflete o conteúdo produzido. A verificação de determinismo exige
-  reconstrução e comparação separadas.
-- Ainda é experimental no Nix; não é o modo padrão.
-- As variantes CA ficam em `legacyPackages.<system>.ca` para que
-  `nix flake check` não tente instanciá-las em instalações sem a feature.
+`arkhe-verify` executa as suítes CLI/core/verifier em `checkPhase`. Os alvos `arkhe-core --test golden_vectors` e `arkhe-verify-core --test golden_contract` são obrigatórios e precisam executar pelo menos um teste aprovado. Os checks `tests-arkhe-core`, `tests-arkhe-kernel` e `tests-arkhe-governance` exercitam as bibliotecas; o primeiro exige novamente o alvo golden_vectors.
 
-## Estado da evidência
+Os checks `reproducible-*` fazem uma segunda construção com variável de ambiente adicional e comparam as saídas com `diff -r`. O script acima é complementar: usa `nix build --rebuild`, desativa substituição e compara a mesma derivação com a saída já registrada. Uma diferença provoca falha; `--keep-failed` permite inspecionar a saída com diffoscope.
 
-| Afirmação | Estado |
-|---|---|
-| As expressões Nix existem e referenciam crates reais do monorepo | observado (inspeção dos arquivos e dos `Cargo.toml`) |
-| Avaliação `nix flake check --no-build --all-systems` | **PASS** em WSL/Nix 2.35.4 |
-| `arkhe-verify` constrói | **PASS** em x86_64-linux |
-| Dez outputs reproduzidos em VM com store próprio | **PASS**; hashes e derivações idênticos ao host |
-| `arkhe-verify` CA tem endereço de conteúdo | **PASS** |
-| Todos os pacotes, incluindo `arkhe-ask` e WASM, constroem | **PASS** em x86_64-linux |
+O smoke test SDD executa o CLI e compara `constitution.cbor` e `tasks.cbor` de duas execuções. O smoke WASM executa provas MMR válidas e adulteradas via bindings Node.js. Clippy tem duas exceções documentadas no README; não é uma alegação de ausência de todos os lints.
+
+## Endereçamento por conteúdo
+
+CA é opt-in: `__contentAddressed=true`, `outputHashMode="recursive"` e `outputHashAlgo="sha256"`. As variantes ficam em `legacyPackages.<system>.ca`. Isso permite o endereço final depender do conteúdo produzido, mas exige a feature experimental `ca-derivations` nos avaliadores/builders e suporte às realisations no cache utilizado. Não substitui a comparação de builds nem torna uma compilação não determinística em determinística.
+
+```bash
+nix build .#legacyPackages.x86_64-linux.ca.arkhe-verify-cli \
+  --extra-experimental-features 'nix-command flakes ca-derivations'
+bash scripts/verify-content-addressing.sh arkhe-verify-cli
+```
 
-Nenhuma linha acima deve ser lida como "passou". O CI é quem produz essa
-evidência.
+A variante CA do verificador foi construída e inspecionada nesta rodada. O modo comum continua como padrão para manter compatibilidade. Os insumos já são fixados: fontes Git pelo lock do consumidor/commit e pelo manifesto SHA-256 do snapshot, crates pelos checksums do Cargo.lock, compilador/std pelos hashes do rust-overlay.
 
-## Riscos conhecidos
+## Evidências e limites
 
-1. **`arkhe-ask`**: `opentelemetry`, `rskafka`, `axum-keycloak-auth` e
-   `pgvector` aumentam muito o tempo de build e a superfície de falha.
-2. **`arkhe-crm-bridge`**: `rusqlite` com `bundled` compila SQLite; exige
-   compilador C no stdenv (disponível), mas aumenta o tempo de build.
-3. **`arkhe-verify-wasm`**: depende de toolchain com std para
-   `wasm32-unknown-unknown`.
-4. **Workspace compartilhado**: `cargoLock.lockFile` resolve os pacotes do
-   `Cargo.lock` para cada pacote. O cache do Nix amortiza, mas o primeiro build
-   baixa e verifica tudo.
-5. **Toolchain efetivo**: estes builds usam Rust 1.99.0 do nixpkgs fixado pelo `flake.lock`, independentemente do arquivo `rust-toolchain.toml` do workspace original.
+[Resultados Rust 1.96.0](validation/rust-1.96.0/results.json) registram 24 checks válidos em x86_64-linux, três reconstruções reais bit-idênticas, hashes, versão do compilador, isolamento de fonte e inspeção de caminhos. Os logs das suítes e do toolchain estão no mesmo diretório. A verificação usa insumos fixados; não afirma igualdade entre arquiteturas ou versões diferentes.
 
-## Ensaio em VM concluído
+O bit executável do checkout participa do hash do `src`. DrvFS e um checkout Git em ext4 podem produzir fontes/derivações com caminhos distintos mesmo quando o conteúdo compilado coincide. Para comparar ambientes, confira o narHash das saídas; CA também pode normalizar o endereço final quando o conteúdo coincide. O README preserva a observação entre checkouts registrada na revisão 5cf45f52f.
 
-Oito executáveis, o WASM e o metapacote foram compilados em uma VM QEMU/KVM com kernel e discos próprios, sem montagem do store do host. O seed excluiu todos os outputs Arkhe, verificados ausentes no início. Os dez hashes e derivações coincidiram com o host. Dependências e toolchain foram fornecidos como insumos fixados comuns; host e VM usam o mesmo equipamento físico. Veja [comparação](validation/vm/comparison.json) e [procedimento](vm-reproduction.md).
+A [rodada de VM anterior](INTEGRATION-REVIEW.md) usava Rust 1.99.0 do nixpkgs. Seus resultados permanecem históricos; a reprodução em VM não foi repetida para Rust 1.96.0. Nesta rodada, aarch64 foi declarado no flake mas seus builds não foram executados.
diff --git a/arkhe/docs/validation/rust-1.96.0/content-addressing.log b/arkhe/docs/validation/rust-1.96.0/content-addressing.log
new file mode 100644
index 000000000000..c83699de3dca
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/content-addressing.log
@@ -0,0 +1,5 @@
+== build CA: path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#legacyPackages.x86_64-linux.ca.arkhe-verify-cli
+waiting for another Nix process to finish fetching input 'github:oxalica/rust-overlay/afcefd09c71e63663a46e4ce5e09968584f2c709?narHash=sha256-fAvtOccUXHVAH5wXK%2BABYUUC47W2qTb9T9EefLcS9ME%3D'...
+this derivation will be built:
+  /nix/store/ln74l6nnpfxnmi3gy5f30x1q17h9zksn-arkhe-verify-0.1.0.drv
+CONTEUDO ENDERECADO: arkhe-verify-cli ca=fixed:r:sha256:0b812x254kjfvmhan1wj81fv13m0gh83xj127ma3y4xb5ah87ygs path=/nix/store/3p3haixpcli6z2f8wavrvbfghwrdpkha-arkhe-verify-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/derivations.json b/arkhe/docs/validation/rust-1.96.0/derivations.json
new file mode 100644
index 000000000000..92cee3d817ee
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/derivations.json
@@ -0,0 +1,174 @@
+{
+  "checks": {
+    "arkhe": {
+      "drv": "/nix/store/ywa5rqz21454xhzr42azqiisjv6m1g4c-arkhe-0.1.0.drv",
+      "out": "/nix/store/k8011lzr8gk2v67bpvhffy94zcn000pk-arkhe-0.1.0"
+    },
+    "arkhe-ask": {
+      "drv": "/nix/store/n56xdy46k849cq81746a5ggmlw2spzc9-arkhe-ask-0.1.0.drv",
+      "out": "/nix/store/bd6sf96d6snn73i9lgbz3cmlxx58dnmc-arkhe-ask-0.1.0"
+    },
+    "arkhe-crm-bridge": {
+      "drv": "/nix/store/nvbc0889nv2finh984438y2nchqbf05r-arkhe-crm-bridge-0.1.0.drv",
+      "out": "/nix/store/wm8ak3vyp1g8vc80nhdgp931am0lnr6g-arkhe-crm-bridge-0.1.0"
+    },
+    "arkhe-ollama": {
+      "drv": "/nix/store/dqg62ac8ag0i381isc9bklhddbzcfndv-arkhe-ollama-0.1.0.drv",
+      "out": "/nix/store/08wcw9hfw0ifkjq0njn1crabn4snkfdf-arkhe-ollama-0.1.0"
+    },
+    "arkhe-python-gate": {
+      "drv": "/nix/store/ybq9a069k6y5lbyfwchiimlw0k10hgss-arkhe-python-gate-0.1.0.drv",
+      "out": "/nix/store/fmhd8jzz46d0m1m8mw1pbhwh9haqqh7v-arkhe-python-gate-0.1.0"
+    },
+    "arkhe-runtime": {
+      "drv": "/nix/store/cdnymwg57qyksfq59965yjaxs4amkcfv-arkhe-runtime-0.1.0.drv",
+      "out": "/nix/store/3wpw98705pjhkp4vbw2mnr9rvmbkvr89-arkhe-runtime-0.1.0"
+    },
+    "arkhe-sdd-parser": {
+      "drv": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv",
+      "out": "/nix/store/6dg870pqnby6hv7xdh6y4bjr7jqvbkdi-arkhe-sdd-parser-0.1.0"
+    },
+    "arkhe-sql-migrate": {
+      "drv": "/nix/store/awbfrxps9ycr058f1793dbxf5bk3wj2p-arkhe-sql-migrate-0.1.0.drv",
+      "out": "/nix/store/130sc4wkayb32k9arvdaq8kxc0fdizdg-arkhe-sql-migrate-0.1.0"
+    },
+    "arkhe-twin": {
+      "drv": "/nix/store/8dri0c98jill66d3qdhd8p7c7gb5kz4s-arkhe-twin-0.1.0.drv",
+      "out": "/nix/store/rz1m20aqjfb31sh2j9hzsd8ji8g0xjsa-arkhe-twin-0.1.0"
+    },
+    "arkhe-verify": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "out": "/nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0"
+    },
+    "arkhe-verify-wasm": {
+      "drv": "/nix/store/s9mfy25h9xgk90c89ygsxz8g9smgxi33-arkhe-verify-wasm-0.1.0.drv",
+      "out": "/nix/store/rj1iiaisbr9c7xy8q7qxx1g3iyvf0add-arkhe-verify-wasm-0.1.0"
+    },
+    "modules": {
+      "drv": "/nix/store/d3i69hr3lclj6mla3fk2c0a7yxla742i-arkhe-modules-eval.drv",
+      "out": "/nix/store/xz5440n38h8niwzgxj0zhwywwlp4031h-arkhe-modules-eval"
+    },
+    "reproducible-arkhe-sdd-parser": {
+      "drv": "/nix/store/lhz8k6mgvpvlpnbk4h8s7sq2m11h95vf-arkhe-reproducible-arkhe-sdd-parser.drv",
+      "out": "/nix/store/rq6i147wb5yn5d5xh8ns651gbjhsvjmr-arkhe-reproducible-arkhe-sdd-parser"
+    },
+    "reproducible-arkhe-verify": {
+      "drv": "/nix/store/b9h5xrmf60y0pc0yf1djnc3v79nnzg6w-arkhe-reproducible-arkhe-verify.drv",
+      "out": "/nix/store/ly62vziyg6r1pzfpa2r1zbwya5445mzm-arkhe-reproducible-arkhe-verify"
+    },
+    "reproducible-arkhe-verify-wasm": {
+      "drv": "/nix/store/8qcq4s5a8c1zgq3is3j1hs225lanqvr5-arkhe-reproducible-arkhe-verify-wasm.drv",
+      "out": "/nix/store/vga8v3jvp4npl3kafshmf5wwva2i0vvw-arkhe-reproducible-arkhe-verify-wasm"
+    },
+    "sdd-parser-smoke": {
+      "drv": "/nix/store/7kwwkmqda8gpg34f69qwaknj2pv8cqs6-arkhe-sdd-parser-smoke.drv",
+      "out": "/nix/store/cvh5a67s5vr4lg4mw5av87yp2zbmq77b-arkhe-sdd-parser-smoke",
+      "valid": true
+    },
+    "smoke": {
+      "drv": "/nix/store/kn64pnn0b8shfxhwrji6fflaln2ab4k8-arkhe-verify-smoke.drv",
+      "out": "/nix/store/hl18rbzgilaqvz7ils2cnyl6qh54azp8-arkhe-verify-smoke"
+    },
+    "source-manifest": {
+      "drv": "/nix/store/n0nzygq3ahr0p2rqm1q9bfrh0r2p8w88-arkhe-source-manifest.drv",
+      "out": "/nix/store/zdj4i0949k0bjl957f31r5zvhmjifdvy-arkhe-source-manifest"
+    },
+    "tests-arkhe-core": {
+      "drv": "/nix/store/xlc7zl7qf5i854jiq27pjwfihr1ghmbs-arkhe-core-tests-0.1.0.drv",
+      "out": "/nix/store/f851llcgy0qmhr9q6kb5jhab8gfskfgz-arkhe-core-tests-0.1.0",
+      "valid": true
+    },
+    "tests-arkhe-governance": {
+      "drv": "/nix/store/mcljw92bl2hkh4fwsv22z9xncmhvl5gv-arkhe-governance-tests-0.1.0.drv",
+      "out": "/nix/store/a3jlk080vkxv0wxj3r802d9csx8ibbjn-arkhe-governance-tests-0.1.0",
+      "valid": true
+    },
+    "tests-arkhe-kernel": {
+      "drv": "/nix/store/b734l891391wk9hqfydifd8zsnc1glfk-arkhe-kernel-tests-0.1.0.drv",
+      "out": "/nix/store/abg7i8zrc99k2wi7jca18kd2x7cn048s-arkhe-kernel-tests-0.1.0",
+      "valid": true
+    },
+    "tests-clippy": {
+      "drv": "/nix/store/yii9y70wswacgwfaaakp8yrx06anq1lb-arkhe-clippy-0.1.0.drv",
+      "out": "/nix/store/ndkn6d0laazmzi61k1596bcbzm0w62ml-arkhe-clippy-0.1.0",
+      "valid": true
+    },
+    "toolchain-version": {
+      "drv": "/nix/store/6g5ij4krdp4fz26bfyazbgpcp6aj5lp2-arkhe-toolchain-version.drv",
+      "out": "/nix/store/64m3kmgjsa0004jipwcmip58rg20pi5n-arkhe-toolchain-version",
+      "valid": true
+    },
+    "wasm-smoke": {
+      "drv": "/nix/store/fla27g1zyma39kgri9zqdgc59byqwmky-arkhe-wasm-smoke.drv",
+      "out": "/nix/store/wqv5ip3lln6xi4jlbnvp5nwfd8lq0m6m-arkhe-wasm-smoke",
+      "valid": true
+    }
+  },
+  "packages": {
+    "arkhe": {
+      "drv": "/nix/store/ywa5rqz21454xhzr42azqiisjv6m1g4c-arkhe-0.1.0.drv",
+      "out": "/nix/store/k8011lzr8gk2v67bpvhffy94zcn000pk-arkhe-0.1.0",
+      "src": null
+    },
+    "arkhe-ask": {
+      "drv": "/nix/store/n56xdy46k849cq81746a5ggmlw2spzc9-arkhe-ask-0.1.0.drv",
+      "out": "/nix/store/bd6sf96d6snn73i9lgbz3cmlxx58dnmc-arkhe-ask-0.1.0",
+      "src": "/nix/store/gafnid6n52vjwkb3rgx3fzfpn8qnaj9b-source"
+    },
+    "arkhe-crm-bridge": {
+      "drv": "/nix/store/nvbc0889nv2finh984438y2nchqbf05r-arkhe-crm-bridge-0.1.0.drv",
+      "out": "/nix/store/wm8ak3vyp1g8vc80nhdgp931am0lnr6g-arkhe-crm-bridge-0.1.0",
+      "src": "/nix/store/n4axfyl3amjdwzfn844z5glw279iwggc-source"
+    },
+    "arkhe-ollama": {
+      "drv": "/nix/store/dqg62ac8ag0i381isc9bklhddbzcfndv-arkhe-ollama-0.1.0.drv",
+      "out": "/nix/store/08wcw9hfw0ifkjq0njn1crabn4snkfdf-arkhe-ollama-0.1.0",
+      "src": "/nix/store/49z22z90kz5kxszsw9q820l8hb271kxh-source"
+    },
+    "arkhe-python-gate": {
+      "drv": "/nix/store/ybq9a069k6y5lbyfwchiimlw0k10hgss-arkhe-python-gate-0.1.0.drv",
+      "out": "/nix/store/fmhd8jzz46d0m1m8mw1pbhwh9haqqh7v-arkhe-python-gate-0.1.0",
+      "src": "/nix/store/58kq4iysanpkfkmdwxypgv2ixh6xid7y-source"
+    },
+    "arkhe-runtime": {
+      "drv": "/nix/store/cdnymwg57qyksfq59965yjaxs4amkcfv-arkhe-runtime-0.1.0.drv",
+      "out": "/nix/store/3wpw98705pjhkp4vbw2mnr9rvmbkvr89-arkhe-runtime-0.1.0",
+      "src": "/nix/store/cj75n2i0x5ybriby132lgisva96nnaqc-source"
+    },
+    "arkhe-sdd-parser": {
+      "drv": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv",
+      "out": "/nix/store/6dg870pqnby6hv7xdh6y4bjr7jqvbkdi-arkhe-sdd-parser-0.1.0",
+      "src": "/nix/store/8mg36x2mw8jxf1pcyrz681bafl6jqbk8-source"
+    },
+    "arkhe-sql-migrate": {
+      "drv": "/nix/store/awbfrxps9ycr058f1793dbxf5bk3wj2p-arkhe-sql-migrate-0.1.0.drv",
+      "out": "/nix/store/130sc4wkayb32k9arvdaq8kxc0fdizdg-arkhe-sql-migrate-0.1.0",
+      "src": "/nix/store/600hwn7m504g8qq69s87f2sw9qwbbdbg-source"
+    },
+    "arkhe-twin": {
+      "drv": "/nix/store/8dri0c98jill66d3qdhd8p7c7gb5kz4s-arkhe-twin-0.1.0.drv",
+      "out": "/nix/store/rz1m20aqjfb31sh2j9hzsd8ji8g0xjsa-arkhe-twin-0.1.0",
+      "src": "/nix/store/v5vrx63qqa32hzshzcydkbsddy5hw0dy-source"
+    },
+    "arkhe-verify": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "out": "/nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0",
+      "src": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source"
+    },
+    "arkhe-verify-cli": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "out": "/nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0",
+      "src": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source"
+    },
+    "arkhe-verify-wasm": {
+      "drv": "/nix/store/s9mfy25h9xgk90c89ygsxz8g9smgxi33-arkhe-verify-wasm-0.1.0.drv",
+      "out": "/nix/store/rj1iiaisbr9c7xy8q7qxx1g3iyvf0add-arkhe-verify-wasm-0.1.0",
+      "src": "/nix/store/xvbbx06b2jfpxw5kyskx7v8hlghkvdax-source"
+    },
+    "default": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "out": "/nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0",
+      "src": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source"
+    }
+  }
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/flake-check.log b/arkhe/docs/validation/rust-1.96.0/flake-check.log
new file mode 100644
index 0000000000000000000000000000000000000000..04ebc667625be0b32afe78e44b3ac4cff0cc3bbc
GIT binary patch
literal 16005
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
XCr1~uCA(N1R3L%NDuu+H96c@oENQ{#

literal 0
HcmV?d00001

diff --git a/arkhe/docs/validation/rust-1.96.0/hashes.json b/arkhe/docs/validation/rust-1.96.0/hashes.json
new file mode 100644
index 000000000000..0d79f5315ad1
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/hashes.json
@@ -0,0 +1,5 @@
+{
+  "arkhe-verify-cli": "sha256-+vmDoCqrEz9UPSLIPhB8oI6wXUCSB6tg3U5OUkQXAS0=",
+  "arkhe-verify-wasm": "sha256-UQi2HohdpttuenoFcZ22EZVw8FW+GaN3aYFNRngIgn4=",
+  "arkhe-sdd-parser": "sha256-MG84KZNsiV1eEVbbwiit4dWBlrM2EO7e3R5xwzyvChU="
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/loose-copy-flake-check.log b/arkhe/docs/validation/rust-1.96.0/loose-copy-flake-check.log
new file mode 100644
index 0000000000000000000000000000000000000000..0c6ab44aafaae43d5ba188f21d988538e231843c
GIT binary patch
literal 6875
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

literal 0
HcmV?d00001

diff --git a/arkhe/docs/validation/rust-1.96.0/machine-path-scan.json b/arkhe/docs/validation/rust-1.96.0/machine-path-scan.json
new file mode 100644
index 000000000000..c56d93ea4f56
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/machine-path-scan.json
@@ -0,0 +1,29 @@
+{
+  "arkhe-verify-cli": {
+    "status": "PASS",
+    "file": "/nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0/bin/arkhe-verify",
+    "excluded_prefixes": [
+      "/mnt/d/arkhe",
+      "/home/arkhen",
+      "D:\\arkhe"
+    ]
+  },
+  "arkhe-verify-wasm": {
+    "status": "PASS",
+    "file": "/nix/store/rj1iiaisbr9c7xy8q7qxx1g3iyvf0add-arkhe-verify-wasm-0.1.0/lib/arkhe-verify.wasm",
+    "excluded_prefixes": [
+      "/mnt/d/arkhe",
+      "/home/arkhen",
+      "D:\\arkhe"
+    ]
+  },
+  "arkhe-sdd-parser": {
+    "status": "PASS",
+    "file": "/nix/store/6dg870pqnby6hv7xdh6y4bjr7jqvbkdi-arkhe-sdd-parser-0.1.0/bin/arkhe-sdd-parser",
+    "excluded_prefixes": [
+      "/mnt/d/arkhe",
+      "/home/arkhen",
+      "D:\\arkhe"
+    ]
+  }
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/overlay.json b/arkhe/docs/validation/rust-1.96.0/overlay.json
new file mode 100644
index 000000000000..a526148f0f56
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/overlay.json
@@ -0,0 +1,17 @@
+{
+  "status": "PASS",
+  "packages": {
+    "arkhe-sdd-parser": {
+      "flake": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv",
+      "overlay": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv"
+    },
+    "arkhe-verify-cli": {
+      "flake": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "overlay": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv"
+    },
+    "arkhe-verify-wasm": {
+      "flake": "/nix/store/xywk38zryzy51vlijrzyc4npkhqqa2r9-arkhe-verify-wasm-0.1.0.drv",
+      "overlay": "/nix/store/xywk38zryzy51vlijrzyc4npkhqqa2r9-arkhe-verify-wasm-0.1.0.drv"
+    }
+  }
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/rebuild-filtered-wasm.log b/arkhe/docs/validation/rust-1.96.0/rebuild-filtered-wasm.log
new file mode 100644
index 0000000000000000000000000000000000000000..46d30c3b9be583a21bed36d12406320b7fd8e3af
GIT binary patch
literal 713
zcmXSCC}zlEuwqbPaAZ(mNM^`q$YV%j$Ye-oC}k*ONMv}we=iv4Gbk`X)EY79G2}4h
zGbA%4GUPC1Fyu27Gn6p6G2}B8F_beTG88eSFk~|1F{CpnFyz7YmN29;<T5BQq%x#2
zq%veOlrVryOazmq48>r53SeF?Lq0<an3cki%Amkd#E{AWVWlz@GZZkSf^AI%tKnkc
zVkj@pu~KkL%*;tmQ7Fk*C@x7XDp4rONL47VEG|jSO;IQ<PAyU>PAx9Z%+FIu%P&$;
zPb|vLNX=8%QwUB?RmjROEy_#GNiN9&OXlVmr7EPPmLz886zg%>+A0(zmSkAz=jN5@
zr|5$<>X+viW$Wi<Rup8X7wdwBbTjixQqzkPOEUBGAc~YB;$^8tnQ4`}<%z|)Rtia_
znK>y6nR%JXnTa{nHCk7<C>3lxS8_&ba&~53x<Y<wNkM5zu|j^Df;z~x`o$&rMXCD5
zmbqz_My45-73tZQ2FVtdmFdM5RTk-%#kuJfna0LY4<R{R*Feuu&p<Dws7zf?Pme3e
zH6X~}B{a%2%+*H$!<P!h8Hq-wX1bw)nMNM@87T!NC8eo(`EJQkMn<ktVdWNX;o9zr
ze#VKBZhk>|>7MC%CbkMl&MV3?%*;&8EKVx2Og68mv?w$$tf(+dH_ogqOEXAJNx|hj
FE&zK~-w*%*

literal 0
HcmV?d00001

diff --git a/arkhe/docs/validation/rust-1.96.0/rebuild.log b/arkhe/docs/validation/rust-1.96.0/rebuild.log
new file mode 100644
index 000000000000..80cb28136143
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/rebuild.log
@@ -0,0 +1,14 @@
+wsl: Failed to start the systemd user session for 'arkhen'. See journalctl for more details.
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-verify-cli: build inicial
+waiting for another Nix process to finish fetching input 'github:oxalica/rust-overlay/afcefd09c71e63663a46e4ce5e09968584f2c709?narHash=sha256-fAvtOccUXHVAH5wXK%2BABYUUC47W2qTb9T9EefLcS9ME%3D'...
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-verify-cli: --rebuild
+checking outputs of '/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv'...
+REPRODUZIVEL arkhe-verify-cli sha256-+vmDoCqrEz9UPSLIPhB8oI6wXUCSB6tg3U5OUkQXAS0= /nix/store/nyc4i7vdxj2vy0vipcz55izyadkvpxvw-arkhe-verify-0.1.0
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-verify-wasm: build inicial
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-verify-wasm: --rebuild
+checking outputs of '/nix/store/xywk38zryzy51vlijrzyc4npkhqqa2r9-arkhe-verify-wasm-0.1.0.drv'...
+REPRODUZIVEL arkhe-verify-wasm sha256-UQi2HohdpttuenoFcZ22EZVw8FW+GaN3aYFNRngIgn4= /nix/store/pfzb0rk8zhdpffjnb2sbbsbjf3b470zz-arkhe-verify-wasm-0.1.0
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-sdd-parser: build inicial
+== path:/mnt/d/arkhe/work/nixpkgs-arkhe-integration/arkhe#arkhe-sdd-parser: --rebuild
+checking outputs of '/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv'...
+REPRODUZIVEL arkhe-sdd-parser sha256-MG84KZNsiV1eEVbbwiit4dWBlrM2EO7e3R5xwzyvChU= /nix/store/6dg870pqnby6hv7xdh6y4bjr7jqvbkdi-arkhe-sdd-parser-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/results.json b/arkhe/docs/validation/rust-1.96.0/results.json
new file mode 100644
index 000000000000..6553e7d8453e
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/results.json
@@ -0,0 +1,44 @@
+{
+  "date": "2026-10-29",
+  "host": "Ubuntu WSL x86_64-linux",
+  "nix": "2.35.4",
+  "rust": "1.96.0 (ac68faa20 2026-05-25)",
+  "nixpkgs_rev": "31ecbaca1bdefa45dffc409f0250bd8039ea0010",
+  "rust_overlay_rev": "afcefd09c71e63663a46e4ce5e09968584f2c709",
+  "snapshot_files": 598,
+  "snapshot_matches_workspace": true,
+  "flake_check": "PASS",
+  "flake_check_count": 24,
+  "checks_use_cached_valid_outputs": true,
+  "fresh_rebuild": {
+    "status": "PASS",
+    "packages": {
+      "arkhe-verify-cli": "sha256-+vmDoCqrEz9UPSLIPhB8oI6wXUCSB6tg3U5OUkQXAS0=",
+      "arkhe-verify-wasm": "sha256-UQi2HohdpttuenoFcZ22EZVw8FW+GaN3aYFNRngIgn4=",
+      "arkhe-sdd-parser": "sha256-MG84KZNsiV1eEVbbwiit4dWBlrM2EO7e3R5xwzyvChU="
+    }
+  },
+  "source_isolation": "PASS: unrelated crate edits, undeclared Cargo projects and generated WASM pkg files do not affect priority src/drv hashes",
+  "host_path_scan": "PASS for /mnt/d/arkhe, /home/arkhen and D:\\arkhe",
+  "content_addressing": "PASS: verifier variant has a fixed recursive SHA-256 content address",
+  "rust_196_vm_reproduction": "NOT_RUN",
+  "aarch64_builds": "NOT_RUN",
+  "consumer_overlay": "PASS: same pinned derivations as flake packages",
+  "local_entrypoint_builds": {
+    "D:/arkhe/nixpkgs-arkhe": "PASS",
+    "D:/arkhe/work/nixpkgs-arkhe-integration/arkhe": "PASS"
+  },
+  "source_manifest_sha256": "055e776d1e29789c3d4269796f0db4046ddedc9b4316a6e14fc6702b1bd7dda4",
+  "sandbox": true,
+  "rebuild_log_map": {
+    "arkhe-verify-cli": "rebuild.log",
+    "arkhe-sdd-parser": "rebuild.log",
+    "arkhe-verify-wasm": "rebuild-filtered-wasm.log"
+  },
+  "loose_copy_backup": "D:/arkhe/work/nixpkgs-arkhe-before-196-refresh-20261029-173030",
+  "local_entrypoint_checks": {
+    "D:/arkhe/nixpkgs-arkhe": "PASS",
+    "integration/arkhe": "PASS"
+  },
+  "fixed_source_hashes": "source-hashes.json"
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/sdd-parser-smoke.log b/arkhe/docs/validation/rust-1.96.0/sdd-parser-smoke.log
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/arkhe/docs/validation/rust-1.96.0/source-filter.json b/arkhe/docs/validation/rust-1.96.0/source-filter.json
new file mode 100644
index 000000000000..249c12596afd
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/source-filter.json
@@ -0,0 +1,48 @@
+{
+  "status": "PASS",
+  "mutation": "apps/arkhe-ask/src/main.rs comment",
+  "unaffected": [
+    "arkhe-verify-cli",
+    "arkhe-verify-wasm",
+    "arkhe-sdd-parser"
+  ],
+  "ignored_undeclared_project": true,
+  "ignored_wasm_pkg_output": true,
+  "positive_control_changed": "arkhe-ask",
+  "before": {
+    "arkhe-ask": {
+      "drv": "/nix/store/n56xdy46k849cq81746a5ggmlw2spzc9-arkhe-ask-0.1.0.drv",
+      "src": "/nix/store/gafnid6n52vjwkb3rgx3fzfpn8qnaj9b-source"
+    },
+    "arkhe-sdd-parser": {
+      "drv": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv",
+      "src": "/nix/store/8mg36x2mw8jxf1pcyrz681bafl6jqbk8-source"
+    },
+    "arkhe-verify-cli": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "src": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source"
+    },
+    "arkhe-verify-wasm": {
+      "drv": "/nix/store/s9mfy25h9xgk90c89ygsxz8g9smgxi33-arkhe-verify-wasm-0.1.0.drv",
+      "src": "/nix/store/xvbbx06b2jfpxw5kyskx7v8hlghkvdax-source"
+    }
+  },
+  "after": {
+    "arkhe-ask": {
+      "drv": "/nix/store/2n8xnaml6vxln8kw1dajv8fwvx4gw8mc-arkhe-ask-0.1.0.drv",
+      "src": "/nix/store/2h22a16chdabsr9q6v8r8p5qf91r9wbi-source"
+    },
+    "arkhe-sdd-parser": {
+      "drv": "/nix/store/kx3z9yqdygjmlakzq0n23cd6dlx2yhjr-arkhe-sdd-parser-0.1.0.drv",
+      "src": "/nix/store/8mg36x2mw8jxf1pcyrz681bafl6jqbk8-source"
+    },
+    "arkhe-verify-cli": {
+      "drv": "/nix/store/bdsa06s2q4mr3m5y18ys2s1lafab4z68-arkhe-verify-0.1.0.drv",
+      "src": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source"
+    },
+    "arkhe-verify-wasm": {
+      "drv": "/nix/store/s9mfy25h9xgk90c89ygsxz8g9smgxi33-arkhe-verify-wasm-0.1.0.drv",
+      "src": "/nix/store/xvbbx06b2jfpxw5kyskx7v8hlghkvdax-source"
+    }
+  }
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/source-hashes.json b/arkhe/docs/validation/rust-1.96.0/source-hashes.json
new file mode 100644
index 000000000000..38ca09b98863
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/source-hashes.json
@@ -0,0 +1,14 @@
+{
+  "arkhe-verify-cli": {
+    "path": "/nix/store/axw7gxnaip6hvfbw8cpgalzhipmwdcy2-source",
+    "narHash": "sha256-QA/dwdFAIF7++E/OMlk3TWhPeALbm03+d2ZVQKqwPco="
+  },
+  "arkhe-verify-wasm": {
+    "path": "/nix/store/xvbbx06b2jfpxw5kyskx7v8hlghkvdax-source",
+    "narHash": "sha256-dWtyo5x9k1Q7enDxV1v9R9eIoqMu9WWZFhY1FYQHLJg="
+  },
+  "arkhe-sdd-parser": {
+    "path": "/nix/store/8mg36x2mw8jxf1pcyrz681bafl6jqbk8-source",
+    "narHash": "sha256-Db3+aPmpPxP4fdwvl0l2w/5gi/+dh/iM1dVSfgpIwyo="
+  }
+}
diff --git a/arkhe/docs/validation/rust-1.96.0/tests-arkhe-core.log b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-core.log
new file mode 100644
index 000000000000..6c692ff5db22
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-core.log
@@ -0,0 +1,96 @@
+Running phase: unpackPhase
+@nix { "action": "setPhase", "phase": "unpackPhase" }
+unpacking source archive /nix/store/fchdjfjkfy9wqw50qlm5csn9qx75p582-source
+source root is source
+Executing cargoSetupPostUnpackHook
+Finished cargoSetupPostUnpackHook
+unpackPhase completed in 1 minutes 36 seconds
+Running phase: patchPhase
+@nix { "action": "setPhase", "phase": "patchPhase" }
+Executing cargoSetupPostPatchHook
+Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
+Finished cargoSetupPostPatchHook
+Running phase: updateAutotoolsGnuConfigScriptsPhase
+@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
+Running phase: configurePhase
+@nix { "action": "setPhase", "phase": "configurePhase" }
+Running phase: buildPhase
+@nix { "action": "setPhase", "phase": "buildPhase" }
+no Makefile or custom buildPhase, doing nothing
+Running phase: checkPhase
+@nix { "action": "setPhase", "phase": "checkPhase" }
+   Compiling proc-macro2 v1.0.107
+   Compiling quote v1.0.47
+   Compiling unicode-ident v1.0.27
+   Compiling serde_core v1.0.229
+   Compiling shlex v2.0.1
+   Compiling find-msvc-tools v0.1.14
+   Compiling zmij v1.0.23
+   Compiling serde_json v1.0.154
+   Compiling serde v1.0.229
+   Compiling thiserror v2.0.21
+   Compiling memchr v2.8.3
+   Compiling constant_time_eq v0.4.2
+   Compiling cfg-if v1.0.5
+   Compiling cpufeatures v0.3.1
+   Compiling cc v1.8.0
+   Compiling arrayvec v0.7.8
+   Compiling itoa v1.0.18
+   Compiling syn v3.0.9
+   Compiling blake3 v1.8.7
+   Compiling thiserror-impl v2.0.21
+   Compiling serde_derive v1.0.229
+   Compiling async-trait v0.1.92
+   Compiling arkhe-core v0.1.0 (/build/source/kernel/arkhe-core)
+    Finished `test` profile [unoptimized + debuginfo] target(s) in 46.08s
+     Running unittests src/lib.rs (target/debug/deps/arkhe_core-60399d95b3c9fcbe)
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
+
+     Running tests/canonical_bytes.rs (target/debug/deps/canonical_bytes-77b68afde476fee5)
+
+running 3 tests
+test byte_string_length_headers_use_shortest_encoding ... ok
+test duplicate_keys_cannot_create_ambiguous_cbor ... ok
+test typed_bytes_match_literal_cbor_and_maps_ignore_insertion_order ... ok
+
+test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
+
+     Running tests/golden_vectors.rs (target/debug/deps/golden_vectors-4d95939f77f7e654)
+
+running 4 tests
+test optional_classification_matches_independent_python_vectors ... ok
+test canonical_booleans_for_opt_in_formal_predicates ... ok
+test worker_unsigned_fields_and_reference_order_are_digest_bound ... ok
+test independent_python_vectors ... ok
+
+test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s
+
+   Doc-tests arkhe_core
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
+
+== teste obrigatório: arkhe-core --test golden_vectors
+    Finished `test` profile [unoptimized + debuginfo] target(s) in 1.33s
+     Running tests/golden_vectors.rs (target/debug/deps/golden_vectors-4d95939f77f7e654)
+
+running 4 tests
+test optional_classification_matches_independent_python_vectors ... ok
+test worker_unsigned_fields_and_reference_order_are_digest_bound ... ok
+test canonical_booleans_for_opt_in_formal_predicates ... ok
+test independent_python_vectors ... ok
+
+test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
+
+checkPhase completed in 51 seconds
+Running phase: installPhase
+@nix { "action": "setPhase", "phase": "installPhase" }
+Running phase: fixupPhase
+@nix { "action": "setPhase", "phase": "fixupPhase" }
+shrinking RPATHs of ELF executables and libraries in /nix/store/f851llcgy0qmhr9q6kb5jhab8gfskfgz-arkhe-core-tests-0.1.0
+checking for references to /build/ in /nix/store/f851llcgy0qmhr9q6kb5jhab8gfskfgz-arkhe-core-tests-0.1.0...
+patching script interpreter paths in /nix/store/f851llcgy0qmhr9q6kb5jhab8gfskfgz-arkhe-core-tests-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/tests-arkhe-governance.log b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-governance.log
new file mode 100644
index 000000000000..a2a4d1195959
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-governance.log
@@ -0,0 +1,164 @@
+Running phase: unpackPhase
+@nix { "action": "setPhase", "phase": "unpackPhase" }
+unpacking source archive /nix/store/3qn6ap9aci9vsr1ydyixg7h9r58sw1w9-source
+source root is source
+Executing cargoSetupPostUnpackHook
+Finished cargoSetupPostUnpackHook
+unpackPhase completed in 2 minutes 42 seconds
+Running phase: patchPhase
+@nix { "action": "setPhase", "phase": "patchPhase" }
+Executing cargoSetupPostPatchHook
+Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
+Finished cargoSetupPostPatchHook
+Running phase: updateAutotoolsGnuConfigScriptsPhase
+@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
+Running phase: configurePhase
+@nix { "action": "setPhase", "phase": "configurePhase" }
+Running phase: buildPhase
+@nix { "action": "setPhase", "phase": "buildPhase" }
+no Makefile or custom buildPhase, doing nothing
+Running phase: checkPhase
+@nix { "action": "setPhase", "phase": "checkPhase" }
+   Compiling proc-macro2 v1.0.107
+   Compiling unicode-ident v1.0.27
+   Compiling quote v1.0.47
+   Compiling version_check v0.9.5
+   Compiling typenum v1.20.1
+   Compiling find-msvc-tools v0.1.14
+   Compiling semver v1.0.28
+   Compiling shlex v2.0.1
+   Compiling serde_core v1.0.229
+   Compiling cfg-if v1.0.5
+   Compiling zmij v1.0.23
+   Compiling serde_json v1.0.154
+   Compiling serde v1.0.229
+   Compiling cpufeatures v0.2.17
+   Compiling thiserror v2.0.21
+   Compiling zeroize v1.9.0
+   Compiling rustc_version v0.4.1
+   Compiling cc v1.8.0
+   Compiling constant_time_eq v0.4.2
+   Compiling generic-array v0.14.9
+   Compiling arrayvec v0.7.8
+   Compiling subtle v2.6.1
+   Compiling itoa v1.0.18
+   Compiling signature v2.2.0
+   Compiling cpufeatures v0.3.1
+   Compiling memchr v2.8.3
+   Compiling keccak v0.1.6
+   Compiling smallvec v1.16.2
+   Compiling hex v0.4.3
+   Compiling curve25519-dalek v4.1.3
+   Compiling ed25519 v2.2.3
+   Compiling spdx v0.13.5
+   Compiling block-buffer v0.10.4
+   Compiling crypto-common v0.1.6
+   Compiling digest v0.10.7
+   Compiling syn v3.0.9
+   Compiling syn v2.0.119
+   Compiling sha2 v0.10.9
+   Compiling sha3 v0.10.8
+   Compiling blake3 v1.8.7
+   Compiling curve25519-dalek-derive v0.1.1
+   Compiling thiserror-impl v2.0.21
+   Compiling serde_derive v1.0.229
+   Compiling async-trait v0.1.92
+   Compiling ed25519-dalek v2.2.0
+   Compiling arkhe-core v0.1.0 (/build/source/kernel/arkhe-core)
+   Compiling arkhe-verify-core v0.1.0 (/build/source/verification/crates/arkhe-verify-core)
+   Compiling arkhe-governance v0.1.0 (/build/source/governance/arkhe-governance)
+    Finished `test` profile [unoptimized + debuginfo] target(s) in 3m 08s
+     Running unittests src/lib.rs (target/debug/deps/arkhe_governance-201b00414257e18c)
+
+running 15 tests
+test fellegi_sunter::tests::default_probability_and_empty_training ... ok
+test invariant_resolver::tests::model_cache_includes_em_configuration_and_comparisons ... ok
+test fellegi_sunter::tests::smoothing_keeps_degenerate_corpora_finite ... ok
+test policy_bundle::tests::tampered_signature_is_rejected ... ok
+test policy_bundle::tests::required_without_trust_store_is_rejected ... ok
+test policy_bundle::tests::malformed_versions_and_windows_are_refused ... ok
+test policy_bundle::tests::torsion_anchor_never_verifies ... ok
+test policy_bundle::tests::trust_store_admission_is_strict ... ok
+test policy_bundle::tests::unknown_key_is_rejected ... ok
+test policy_bundle::tests::unsigned_bundle_is_dev_only ... ok
+test policy_bundle::tests::tampered_payload_is_rejected ... ok
+test policy_bundle::tests::expired_and_not_yet_valid_are_rejected ... ok
+test policy_bundle::tests::rollback_is_rejected ... ok
+test policy_bundle::tests::valid_bundle_verifies_and_binds ... ok
+test policy_bundle::tests::corrupted_bundles_are_refused ... ok
+
+test result: ok. 15 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 13.86s
+
+     Running tests/invariant_resolver.rs (target/debug/deps/invariant_resolver-309d3ca59f73ce49)
+
+running 20 tests
+test cold_start_single_existing_same_action_is_novel ... ok
+test candidate_and_other_actions_never_enter_training ... ok
+test different_action_same_condition_modality_not_duplicate_with_variance ... ok
+test cold_start_does_not_score_even_at_zero_thresholds ... ok
+test duplicate_is_detected_and_anchored ... ok
+test cold_start_and_conflict_never_invoke_comparisons ... ok
+test conflict_detected_even_with_single_existing_same_action ... ok
+test different_action_is_novel ... ok
+test opposite_modality_is_conflict ... ok
+test no_cross_action_matches_even_for_homogeneous_corpus ... ok
+test existing_refines_candidate_when_less_specific ... ok
+test invalid_parameters_and_repeated_ids_fail_before_logging ... ok
+test multiple_conflicts_report_one_stable_witness_without_semantic_priority ... ok
+test all_weak_permission_combinations ... ok
+test candidate_refines_existing_when_more_specific ... ok
+test specification_small_corpora_do_not_prove_a_match ... ok
+test refinement_band_does_not_duplicate_equal_specificity ... ok
+test optional_impermissible_is_conflict ... ok
+test blocking_cache_survives_reorder_and_invalidates_on_membership_change ... ok
+test log_failures_hide_every_computed_verdict_and_keep_record_digest ... ok
+
+test result: ok. 20 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.14s
+
+     Running tests/ontology_snapshot.rs (target/debug/deps/ontology_snapshot-4701e335c103a1d0)
+
+running 8 tests
+test permutation_preserves_snapshot_identity_and_canonical_corpus ... ok
+test snapshot_owns_its_content_and_canonicalization_preserves_text ... ok
+test independent_cbor_vectors_fix_profile_text_byte_ids_and_integer_widths ... ok
+test duplicate_identity_is_rejected_even_for_identical_records ... ok
+test verified_loading_rejects_tampering_and_accepts_reordered_content ... ok
+test every_stored_invariant_field_is_bound_to_both_digests ... ok
+test corpus_digest_binds_selected_content_not_candidate_scoring_fields ... ok
+test snapshot_adapter_preserves_scoring_and_records_under_permutation ... ok
+
+test result: ok. 8 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s
+
+     Running tests/resolution_binding.rs (target/debug/deps/resolution_binding-47aff82d5508174d)
+
+running 11 tests
+test params_are_validated_and_each_exact_setting_changes_the_digest ... ok
+test algorithm_descriptor_matches_current_model_initialization ... ok
+test preflight_checks_actual_inputs_configuration_and_attached_payload ... ok
+test parameter_cbor_matches_independent_python_ieee754_vector ... ok
+test each_binding_mismatch_is_rejected_without_blocking_scoring_or_logging ... ok
+test zero_tolerance_is_invalid_regardless_of_sign ... ok
+test unknown_backend_versions_fail_closed_without_fabricating_metadata ... ok
+test negative_zero_thresholds_share_parameters_records_and_preflight ... ok
+test slice_and_snapshot_entries_produce_identical_record_identity ... ok
+test all_decision_paths_preserve_the_six_bindings_and_parameter_payload ... ok
+test v2_record_digest_binds_each_input_and_output_field ... ok
+
+test result: ok. 11 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s
+
+   Doc-tests arkhe_governance
+
+running 2 tests
+test governance/arkhe-governance/src/invariant_resolver.rs - invariant_resolver::ComputedVerdict (line 47) - compile fail ... ok
+test governance/arkhe-governance/src/ontology_snapshot.rs - ontology_snapshot::OntologySnapshot (line 53) - compile fail ... ok
+
+test result: ok. 2 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.81s
+
+checkPhase completed in 3 minutes 38 seconds
+Running phase: installPhase
+@nix { "action": "setPhase", "phase": "installPhase" }
+Running phase: fixupPhase
+@nix { "action": "setPhase", "phase": "fixupPhase" }
+shrinking RPATHs of ELF executables and libraries in /nix/store/a3jlk080vkxv0wxj3r802d9csx8ibbjn-arkhe-governance-tests-0.1.0
+checking for references to /build/ in /nix/store/a3jlk080vkxv0wxj3r802d9csx8ibbjn-arkhe-governance-tests-0.1.0...
+patching script interpreter paths in /nix/store/a3jlk080vkxv0wxj3r802d9csx8ibbjn-arkhe-governance-tests-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/tests-arkhe-kernel.log b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-kernel.log
new file mode 100644
index 000000000000..3123c9a5075b
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/tests-arkhe-kernel.log
@@ -0,0 +1,179 @@
+Running phase: unpackPhase
+@nix { "action": "setPhase", "phase": "unpackPhase" }
+unpacking source archive /nix/store/gpkd04c3xxq8dl3m70rq837x1sdg7cpd-source
+source root is source
+Executing cargoSetupPostUnpackHook
+Finished cargoSetupPostUnpackHook
+unpackPhase completed in 2 minutes 48 seconds
+Running phase: patchPhase
+@nix { "action": "setPhase", "phase": "patchPhase" }
+Executing cargoSetupPostPatchHook
+Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
+Finished cargoSetupPostPatchHook
+Running phase: updateAutotoolsGnuConfigScriptsPhase
+@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
+Running phase: configurePhase
+@nix { "action": "setPhase", "phase": "configurePhase" }
+Running phase: buildPhase
+@nix { "action": "setPhase", "phase": "buildPhase" }
+no Makefile or custom buildPhase, doing nothing
+Running phase: checkPhase
+@nix { "action": "setPhase", "phase": "checkPhase" }
+   Compiling proc-macro2 v1.0.107
+   Compiling quote v1.0.47
+   Compiling unicode-ident v1.0.27
+   Compiling version_check v0.9.5
+   Compiling typenum v1.20.1
+   Compiling shlex v2.0.1
+   Compiling serde_core v1.0.229
+   Compiling find-msvc-tools v0.1.14
+   Compiling cfg-if v1.0.5
+   Compiling zmij v1.0.23
+   Compiling serde_json v1.0.154
+   Compiling serde v1.0.229
+   Compiling semver v1.0.28
+   Compiling thiserror v2.0.21
+   Compiling cc v1.8.0
+   Compiling memchr v2.8.3
+   Compiling generic-array v0.14.9
+   Compiling constant_time_eq v0.4.2
+   Compiling itoa v1.0.18
+   Compiling arrayvec v0.7.8
+   Compiling cpufeatures v0.3.1
+   Compiling rustc_version v0.4.1
+   Compiling cpufeatures v0.2.17
+   Compiling zeroize v1.9.0
+   Compiling signature v2.2.0
+   Compiling subtle v2.6.1
+   Compiling smallvec v1.16.2
+   Compiling ed25519 v2.2.3
+   Compiling keccak v0.1.6
+   Compiling spdx v0.13.5
+   Compiling hex v0.4.3
+   Compiling curve25519-dalek v4.1.3
+   Compiling pin-project-lite v0.2.17
+   Compiling base64 v0.22.1
+   Compiling blake3 v1.8.7
+   Compiling syn v3.0.9
+   Compiling syn v2.0.119
+   Compiling block-buffer v0.10.4
+   Compiling crypto-common v0.1.6
+   Compiling digest v0.10.7
+   Compiling sha2 v0.10.9
+   Compiling sha3 v0.10.8
+   Compiling curve25519-dalek-derive v0.1.1
+   Compiling thiserror-impl v2.0.21
+   Compiling serde_derive v1.0.229
+   Compiling async-trait v0.1.92
+   Compiling tokio-macros v2.7.2
+   Compiling tokio v1.53.3
+   Compiling ed25519-dalek v2.2.0
+   Compiling arkhe-core v0.1.0 (/build/source/kernel/arkhe-core)
+   Compiling arkhe-verify-core v0.1.0 (/build/source/verification/crates/arkhe-verify-core)
+   Compiling arkhe-cognition-sdk v0.1.0 (/build/source/cognition/arkhe-cognition-sdk)
+   Compiling arkhe-agent v0.1.0 (/build/source/cognition/arkhe-agent)
+   Compiling arkhe-governance v0.1.0 (/build/source/governance/arkhe-governance)
+   Compiling arkhe-kernel v0.1.0 (/build/source/kernel/arkhe-kernel)
+    Finished `test` profile [unoptimized + debuginfo] target(s) in 5m 19s
+     Running unittests src/lib.rs (target/debug/deps/arkhe_kernel-ad057df97737871f)
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
+
+     Running tests/action_broker.rs (target/debug/deps/action_broker-f123c2b7e6c6fffc)
+
+running 3 tests
+test checkpoint_is_independently_trusted_and_strictly_before_dispatch ... ok
+test broker_requires_admission_and_never_redispatches_success_or_uncertainty ... ok
+test mandate_rejects_tampering_in_every_signed_field_and_signature ... ok
+
+test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.31s
+
+     Running tests/authenticated_dispatch.rs (target/debug/deps/authenticated_dispatch-0700234bcbfd8934)
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
+
+     Running tests/broker_durable.rs (target/debug/deps/broker_durable-9dc2c4ad1be8a7bf)
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
+
+     Running tests/budget_pco.rs (target/debug/deps/budget_pco-9ed10879381a5505)
+
+running 9 tests
+test checker_rejects_false_arithmetic_and_over_budget_conclusion_without_producer ... ok
+test producer_has_bounded_fail_closed_domain ... ok
+test specification_change_during_evidence_lookup_rejects_old_certificate ... ok
+test valid_human_review_and_budget_proof_are_both_required ... ok
+test all_gate_entry_points_reject_proof_bypass_and_review_still_applies ... ok
+test missing_offline_or_wrong_proof_provenance_fails_closed ... ok
+test proof_cannot_override_denial_stop_or_transfer_between_requests ... ok
+test malicious_certificates_are_rejected_even_when_admitted ... ok
+test generated_certificate_roundtrips_and_authorizes_only_after_admission ... ok
+
+test result: ok. 9 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s
+
+     Running tests/formal_predicates.rs (target/debug/deps/formal_predicates-9b1b85dd40753aa6)
+
+running 7 tests
+test zk_requirement_and_governance_denial_cannot_be_bypassed ... ok
+test absent_unadmitted_or_wrong_kind_formal_proof_never_authorizes ... ok
+test license_tampering_policy_swap_and_replay_are_rejected ... ok
+test spdx_obligations_support_and_or_and_reject_unknown_or_disallowed_terms ... ok
+test ap2_retained_checkpoint_time_and_kind_are_enforced ... ok
+test ap2_direct_and_autonomous_role_results_bind_exact_execution ... ok
+test ap2_tampering_and_false_role_results_fail_closed ... ok
+
+test result: ok. 7 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.18s
+
+     Running tests/gravit_translation_contract.rs (target/debug/deps/gravit_translation_contract-6457ea20924456e7)
+
+running 16 tests
+test reproduced_success_with_invalid_hash_is_not_admitted_and_gate_rejects ... ok
+test exact_bytes_and_domain_bind_inputs_even_when_external_id_is_unchanged ... ok
+test admitted_translation_cannot_be_replayed_with_changed_parameters ... ok
+test matching_digest_control_passes_only_with_explicit_test_governance ... ok
+test projection_uses_byte_strings_for_captured_bytes_without_normalizing_numbers ... ok
+test signatures::malformed_preimages_and_noncanonical_base64_fail ... ok
+test well_formed_wrong_hash_and_changed_artifact_fail_closed ... ok
+test substitution_of_captured_bytes_cannot_reuse_the_worker_commitment ... ok
+test success_alone_and_a_different_subject_are_not_accepted ... ok
+test signatures::python_preimages_and_both_signature_layers_verify_in_rust ... ok
+test signatures::valid_signatures_do_not_make_a_wrong_content_hash_admissible ... ok
+test signatures::identity_comes_from_registered_key_not_the_unsigned_verifier_label ... ok
+test signatures::signed_content_and_registry_pass_the_real_gate_under_test_policy_only ... ok
+test signatures::record_signatures_do_not_authenticate_a_tampered_decision ... ok
+test signatures::changed_registry_missing_quorum_repeated_signer_and_root_swap_fail ... ok
+test signatures::tampering_each_signed_field_or_signature_fails ... ok
+
+test result: ok. 16 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.34s
+
+     Running tests/rejection_gates.rs (target/debug/deps/rejection_gates-80bcf8681ab8d053)
+
+running 5 tests
+test emergency_stop_rejects_before_policy ... ok
+test no_evidence_missing_wer_rejects_before_policy ... ok
+test unprotected_intents_still_follow_governance_without_worker_evidence ... ok
+test policy_denied_rejects_even_with_worker_evidence ... ok
+test every_protected_intent_requires_admitted_evidence_before_policy ... ok
+
+test result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
+
+   Doc-tests arkhe_kernel
+
+running 0 tests
+
+test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
+
+checkPhase completed in 5 minutes 40 seconds
+Running phase: installPhase
+@nix { "action": "setPhase", "phase": "installPhase" }
+Running phase: fixupPhase
+@nix { "action": "setPhase", "phase": "fixupPhase" }
+shrinking RPATHs of ELF executables and libraries in /nix/store/abg7i8zrc99k2wi7jca18kd2x7cn048s-arkhe-kernel-tests-0.1.0
+checking for references to /build/ in /nix/store/abg7i8zrc99k2wi7jca18kd2x7cn048s-arkhe-kernel-tests-0.1.0...
+patching script interpreter paths in /nix/store/abg7i8zrc99k2wi7jca18kd2x7cn048s-arkhe-kernel-tests-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/tests-clippy.log b/arkhe/docs/validation/rust-1.96.0/tests-clippy.log
new file mode 100644
index 000000000000..04a810702f89
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/tests-clippy.log
@@ -0,0 +1,131 @@
+Running phase: unpackPhase
+@nix { "action": "setPhase", "phase": "unpackPhase" }
+unpacking source archive /nix/store/qm7lb7v8mgmkm2pyvcwr34zbd43r5v6c-source
+source root is source
+Executing cargoSetupPostUnpackHook
+Finished cargoSetupPostUnpackHook
+Running phase: patchPhase
+@nix { "action": "setPhase", "phase": "patchPhase" }
+Executing cargoSetupPostPatchHook
+Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
+Finished cargoSetupPostPatchHook
+Running phase: updateAutotoolsGnuConfigScriptsPhase
+@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
+Running phase: configurePhase
+@nix { "action": "setPhase", "phase": "configurePhase" }
+Running phase: buildPhase
+@nix { "action": "setPhase", "phase": "buildPhase" }
+no Makefile or custom buildPhase, doing nothing
+Running phase: checkPhase
+@nix { "action": "setPhase", "phase": "checkPhase" }
+   Compiling proc-macro2 v1.0.107
+   Compiling unicode-ident v1.0.27
+   Compiling quote v1.0.47
+    Checking cfg-if v1.0.5
+   Compiling shlex v2.0.1
+   Compiling serde_core v1.0.229
+   Compiling find-msvc-tools v0.1.14
+    Checking memchr v2.8.3
+   Compiling version_check v0.9.5
+   Compiling zmij v1.0.23
+   Compiling serde v1.0.229
+   Compiling thiserror v2.0.21
+   Compiling serde_json v1.0.154
+    Checking constant_time_eq v0.4.2
+   Compiling cc v1.8.0
+    Checking itoa v1.0.18
+    Checking typenum v1.20.1
+    Checking cpufeatures v0.3.1
+    Checking arrayvec v0.7.8
+   Compiling semver v1.0.28
+    Checking cpufeatures v0.2.17
+    Checking keccak v0.1.6
+    Checking subtle v2.6.1
+   Compiling generic-array v0.14.9
+    Checking signature v2.2.0
+    Checking smallvec v1.16.2
+    Checking ed25519 v2.2.3
+    Checking hex v0.4.3
+   Compiling libc v0.2.189
+    Checking regex-syntax v0.8.11
+   Compiling rustc_version v0.4.1
+   Compiling getrandom v0.3.4
+   Compiling rustix v1.1.5
+   Compiling zerocopy v0.8.57
+    Checking spdx v0.13.5
+   Compiling getrandom v0.4.3
+   Compiling curve25519-dalek v4.1.3
+    Checking linux-raw-sys v0.12.1
+    Checking bitflags v2.13.2
+   Compiling autocfg v1.5.1
+    Checking fastrand v2.5.0
+   Compiling syn v3.0.9
+   Compiling syn v2.0.119
+    Checking once_cell v1.21.4
+    Checking quick-error v1.2.3
+    Checking fnv v1.0.7
+    Checking bit-vec v0.8.0
+    Checking rand_core v0.6.4
+   Compiling num-traits v0.2.19
+    Checking unarray v0.1.4
+    Checking bit-set v0.8.0
+    Checking pin-project-lite v0.2.17
+    Checking block-buffer v0.10.4
+    Checking crypto-common v0.1.6
+    Checking base64 v0.22.1
+    Checking aho-corasick v1.1.5
+    Checking digest v0.10.7
+    Checking sha2 v0.10.9
+    Checking sha3 v0.10.8
+    Checking rand_core v0.9.5
+    Checking wait-timeout v0.2.1
+    Checking utf8parse v0.2.2
+    Checking colorchoice v1.0.5
+    Checking rand_xorshift v0.4.0
+    Checking rand v0.9.5
+    Checking anstyle-parse v1.0.0
+    Checking anstyle v1.0.14
+    Checking anstyle-query v1.1.5
+    Checking is_terminal_polyfill v1.70.2
+    Checking strsim v0.11.1
+   Compiling anyhow v1.0.104
+    Checking clap_lex v1.1.1
+    Checking anstream v1.0.0
+   Compiling heck v0.5.0
+   Compiling blake3 v1.8.7
+    Checking regex-automata v0.4.18
+    Checking clap_builder v4.6.7
+    Checking tempfile v3.27.0
+    Checking rusty-fork v0.3.1
+    Checking regex v1.13.1
+   Compiling thiserror-impl v2.0.21
+   Compiling serde_derive v1.0.229
+   Compiling async-trait v0.1.92
+   Compiling tokio-macros v2.7.2
+   Compiling clap_derive v4.6.7
+    Checking tokio v1.53.3
+    Checking ppv-lite86 v0.2.21
+   Compiling zeroize_derive v1.5.0
+   Compiling curve25519-dalek-derive v0.1.1
+    Checking rand_chacha v0.9.0
+    Checking proptest v1.9.0
+    Checking clap v4.6.7
+    Checking zeroize v1.9.0
+    Checking fips204 v0.4.6
+    Checking ed25519-dalek v2.2.0
+    Checking arkhe-core v0.1.0 (/build/source/kernel/arkhe-core)
+    Checking arkhe-verify-core v0.1.0 (/build/source/verification/crates/arkhe-verify-core)
+    Checking arkhe-cognition-sdk v0.1.0 (/build/source/cognition/arkhe-cognition-sdk)
+    Checking arkhe-agent v0.1.0 (/build/source/cognition/arkhe-agent)
+    Checking arkhe-governance v0.1.0 (/build/source/governance/arkhe-governance)
+    Checking arkhe-verify-cli v0.1.0 (/build/source/verification/crates/arkhe-verify-cli)
+    Checking arkhe-kernel v0.1.0 (/build/source/kernel/arkhe-kernel)
+    Checking arkhe-sdd-parser v0.1.0 (/build/source/governance/arkhe-sdd-parser)
+    Finished `dev` profile [unoptimized + debuginfo] target(s) in 13.94s
+Running phase: installPhase
+@nix { "action": "setPhase", "phase": "installPhase" }
+Running phase: fixupPhase
+@nix { "action": "setPhase", "phase": "fixupPhase" }
+shrinking RPATHs of ELF executables and libraries in /nix/store/ndkn6d0laazmzi61k1596bcbzm0w62ml-arkhe-clippy-0.1.0
+checking for references to /build/ in /nix/store/ndkn6d0laazmzi61k1596bcbzm0w62ml-arkhe-clippy-0.1.0...
+patching script interpreter paths in /nix/store/ndkn6d0laazmzi61k1596bcbzm0w62ml-arkhe-clippy-0.1.0
diff --git a/arkhe/docs/validation/rust-1.96.0/toolchain-version.log b/arkhe/docs/validation/rust-1.96.0/toolchain-version.log
new file mode 100644
index 000000000000..631651bfdbb4
--- /dev/null
+++ b/arkhe/docs/validation/rust-1.96.0/toolchain-version.log
@@ -0,0 +1 @@
+rustc 1.96.0 (ac68faa20 2026-05-25)
diff --git a/arkhe/docs/validation/rust-1.96.0/wasm-smoke.log b/arkhe/docs/validation/rust-1.96.0/wasm-smoke.log
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/arkhe/lib/workspace.nix b/arkhe/lib/workspace.nix
index e181079941e8..37f6719af3c5 100644
--- a/arkhe/lib/workspace.nix
+++ b/arkhe/lib/workspace.nix
@@ -21,7 +21,6 @@
 let
   fs = lib.fileset;
 
-  rootStr = toString root;
   rootManifest = lib.importTOML (root + "/Cargo.toml");
   workspaceDeps = rootManifest.workspace.dependencies or { };
 
@@ -40,14 +39,28 @@ let
       ) [ ] (lib.splitString "/" path)
     );
 
-  manifestFiles = fs.fileFilter (file: file.name == "Cargo.toml") root;
-
-  crateDirs = lib.filter (dir: dir != "") (
-    map (file: lib.removePrefix "/" (lib.removePrefix rootStr (toString (dirOf file)))) (
-      fs.toList manifestFiles
+  # Only declared workspace members and their path dependencies belong here.
+  # Scanning every Cargo.toml below root would also discover unrelated copies
+  # in work/, node_modules/, or another packaging snapshot.
+  members = map (
+    member:
+    if lib.any (token: lib.hasInfix token member) [ "*" "?" "[" ] then
+      throw "nixpkgs-arkhe: expand workspace member glob `${member}` into explicit paths"
+    else
+      normalize member
+  ) rootManifest.workspace.members;
+
+  crateDirs = lib.sort builtins.lessThan (
+    map (item: item.key) (
+      builtins.genericClosure {
+        startSet = map (dir: { key = dir; }) members;
+        operator = item: map (dir: { key = dir; }) (pathDepsOf true item.key);
+      }
     )
   );
 
+  manifestFiles = fs.unions (map (dir: root + "/${dir}/Cargo.toml") crateDirs);
+
   manifestOf = dir: lib.importTOML (root + "/${dir}/Cargo.toml");
 
   nameOf = dir: (manifestOf dir).package.name;
@@ -155,7 +168,7 @@ in
 
       src = fs.toSource {
         inherit root;
-        fileset = fs.unions (
+        fileset = fs.difference (fs.unions (
           [
             (root + "/Cargo.toml")
             (root + "/Cargo.lock")
@@ -163,7 +176,13 @@ in
           ]
           ++ map (dir: root + "/${dir}") closure
           ++ map (path: root + "/${path}") extras
-        );
+        )) (fs.unions (lib.concatMap (
+          dir:
+          map (name: fs.maybeMissing (root + "/${dir}/${name}")) (
+            [ "target" "node_modules" ".git" ".venv" "__pycache__" ]
+            ++ lib.optional (nameOf dir == "arkhe-verify-wasm") "pkg"
+          )
+        ) closure));
       };
 
       postPatch = lib.concatMapStrings (stub: ''
diff --git a/arkhe/pkgs/arkhe-verify-wasm.nix b/arkhe/pkgs/arkhe-verify-wasm.nix
index 577ae6a3ae8b..dafc29ee494c 100644
--- a/arkhe/pkgs/arkhe-verify-wasm.nix
+++ b/arkhe/pkgs/arkhe-verify-wasm.nix
@@ -57,7 +57,7 @@ mkArkhePackage {
     description = "Verificador Arkhe compilado para WebAssembly";
     longDescription = ''
       Mesmo crate de verificação usado pelo RBB, exportado como
-      `arkhe-verify-pqc.wasm` para uso em portais e kiosks.
+      `arkhe-verify.wasm` para uso em portais e kiosks.
     '';
   };
 }
diff --git a/arkhe/scripts/check-source-filter.py b/arkhe/scripts/check-source-filter.py
new file mode 100755
index 000000000000..db955ee9f4b9
--- /dev/null
+++ b/arkhe/scripts/check-source-filter.py
@@ -0,0 +1,47 @@
+#!/usr/bin/env python3
+"""Verify package source isolation using a disposable copy of the real flake."""
+import json
+import pathlib
+import shutil
+import subprocess
+import tempfile
+
+root = pathlib.Path(__file__).resolve().parents[1]
+priorities = ['arkhe-verify-cli', 'arkhe-verify-wasm', 'arkhe-sdd-parser']
+with tempfile.TemporaryDirectory(prefix='arkhe-source-filter-') as directory:
+    copied = pathlib.Path(directory) / 'arkhe'
+    def ignore(directory, names):
+        return [name for name in names if name in {'.git', '__pycache__'}
+            or (pathlib.Path(directory) == root / 'docs' and name == 'validation')]
+
+    shutil.copytree(root, copied, ignore=ignore)
+
+    def evaluate():
+        expr = (
+            f'let p = (builtins.getFlake {json.dumps("path:" + str(copied))}).packages.x86_64-linux; '
+            'in builtins.listToAttrs (map (n: {name=n;value={src=toString p.${n}.src;drv=p.${n}.drvPath;};}) '
+            '["arkhe-verify-cli" "arkhe-verify-wasm" "arkhe-sdd-parser" "arkhe-ask"])'
+        )
+        return json.loads(subprocess.check_output(['nix', 'eval', '--impure', '--json', '--expr', expr]))
+
+    before = evaluate()
+    unrelated = copied / 'source/apps/arkhe-ask/src/main.rs'
+    unrelated.write_bytes(unrelated.read_bytes() + b'\n// Source isolation probe.\n')
+    # An undeclared Cargo project and generated wasm-bindgen output must not
+    # become inputs merely because they exist underneath the source root.
+    stray = copied / 'source/unrelated-project/Cargo.toml'
+    stray.parent.mkdir()
+    stray.write_text('[package]\nname = "unrelated-project"\nversion = "0.0.0"\n')
+    generated = copied / 'source/verification/crates/arkhe-verify-wasm/pkg/package.json'
+    generated.parent.mkdir(exist_ok=True)
+    generated.write_bytes(b'{"generatedProbe":true}\n')
+    after = evaluate()
+    for name in priorities:
+        if before[name] != after[name]:
+            raise SystemExit(f'Unrelated source edit changed {name}: {before[name]} -> {after[name]}')
+    if before['arkhe-ask'] == after['arkhe-ask']:
+        raise SystemExit('Positive control failed: arkhe-ask must change')
+    print(json.dumps({'status': 'PASS', 'mutation': 'apps/arkhe-ask/src/main.rs comment',
+        'unaffected': priorities, 'ignored_undeclared_project': True,
+        'ignored_wasm_pkg_output': True, 'positive_control_changed': 'arkhe-ask',
+        'before': before, 'after': after}, indent=2))
