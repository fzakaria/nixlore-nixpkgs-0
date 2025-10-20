From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/45] fetchDenoDeps: init
Date: Mon, 20 Oct 2025 16:52:57 +0000
Message-ID: <453904.patch.cfecdd91ff95@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/cfecdd91ff95b3300e8a4588365f8feec4ce13bf
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../builder-architecture.drawio.svg           |    4 +
 .../deno/fetch-deno-deps/default.nix          |  147 ++
 .../deno/fetch-deno-deps/readme.md            |  976 +++++++++++++
 .../fetch-deno-deps/scripts/deno/.gitignore   |    1 +
 .../fetch-deno-deps/scripts/deno/default.nix  |   45 +
 .../fetch-deno-deps/scripts/deno/deno.json    |    5 +
 .../scripts/deno/src/fetcher/fetch-default.ts |   54 +
 .../scripts/deno/src/fetcher/fetch-https.ts   |   30 +
 .../scripts/deno/src/fetcher/fetch-jsr.ts     |  298 ++++
 .../scripts/deno/src/fetcher/fetch-npm.ts     |  147 ++
 .../deno/src/fetcher/single-fod-fetcher.ts    |  122 ++
 .../file-structure-transformer-npm.ts         |   96 ++
 .../lockfile-transformer.test.ts              |   77 ++
 .../lockfile-transformer.ts                   |  247 ++++
 .../scripts/deno/src/types.d.ts               |  125 ++
 .../fetch-deno-deps/scripts/deno/src/utils.ts |   67 +
 .../.gitignore                                |    1 +
 .../Cargo.lock                                |  987 +++++++++++++
 .../Cargo.toml                                |   13 +
 .../default.nix                               |   23 +
 .../src/main.rs                               |   66 +
 .../deno/fetch-deno-deps/shell.nix            |   13 +
 pkgs/test/build-deno-package/.gitignore       |    3 +
 pkgs/test/build-deno-package/default.nix      |    2 +
 .../fetchDenoDeps-e2e-tests/default.nix       |   20 +
 .../just-jsr/deno.lock                        |   21 +
 .../with-https-and-npm/deno.lock              |  305 ++++
 .../with-https/deno.lock                      |   50 +
 .../integration-tests/.gitignore              |    1 +
 .../integration-tests/default.nix             |   39 +
 .../integration-tests/deno.json               |    5 +
 .../integration-tests/readme.md               |   42 +
 .../integration-tests/shell.nix               |   14 +
 .../integration-tests/src/fetcher.test.ts     | 1223 +++++++++++++++++
 .../src/fileStructureTransformerNpm.test.ts   |  275 ++++
 .../fileStructureTransformerVendor.test.ts    |  254 ++++
 .../src/lockfileTransformer.test.ts           |  366 +++++
 .../integration-tests/src/types.d.ts          |   36 +
 .../integration-tests/src/utils.ts            |  211 +++
 pkgs/test/build-deno-package/shell.nix        |    9 +
 pkgs/test/default.nix                         |    2 +
 pkgs/top-level/all-packages.nix               |   13 +
 42 files changed, 6435 insertions(+)
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/readme.md
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.lock
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.toml
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/shell.nix
 create mode 100644 pkgs/test/build-deno-package/.gitignore
 create mode 100644 pkgs/test/build-deno-package/default.nix
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/just-jsr/deno.lock
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https-and-npm/deno.lock
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https/deno.lock
 create mode 100644 pkgs/test/build-deno-package/integration-tests/.gitignore
 create mode 100644 pkgs/test/build-deno-package/integration-tests/default.nix
 create mode 100644 pkgs/test/build-deno-package/integration-tests/deno.json
 create mode 100644 pkgs/test/build-deno-package/integration-tests/readme.md
 create mode 100644 pkgs/test/build-deno-package/integration-tests/shell.nix
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/types.d.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/utils.ts
 create mode 100644 pkgs/test/build-deno-package/shell.nix

[nixlore: this patch is 871718 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg b/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/.gitignore
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.lock b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.lock
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.toml b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/Cargo.toml
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
diff --git a/pkgs/build-support/deno/fetch-deno-deps/shell.nix b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
diff --git a/pkgs/test/build-deno-package/.gitignore b/pkgs/test/build-deno-package/.gitignore
diff --git a/pkgs/test/build-deno-package/default.nix b/pkgs/test/build-deno-package/default.nix
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/just-jsr/deno.lock b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/just-jsr/deno.lock
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https-and-npm/deno.lock b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https-and-npm/deno.lock
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https/deno.lock b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/with-https/deno.lock
diff --git a/pkgs/test/build-deno-package/integration-tests/.gitignore b/pkgs/test/build-deno-package/integration-tests/.gitignore
diff --git a/pkgs/test/build-deno-package/integration-tests/default.nix b/pkgs/test/build-deno-package/integration-tests/default.nix
diff --git a/pkgs/test/build-deno-package/integration-tests/deno.json b/pkgs/test/build-deno-package/integration-tests/deno.json
diff --git a/pkgs/test/build-deno-package/integration-tests/readme.md b/pkgs/test/build-deno-package/integration-tests/readme.md
diff --git a/pkgs/test/build-deno-package/integration-tests/shell.nix b/pkgs/test/build-deno-package/integration-tests/shell.nix
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/integration-tests/src/types.d.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/utils.ts b/pkgs/test/build-deno-package/integration-tests/src/utils.ts
diff --git a/pkgs/test/build-deno-package/shell.nix b/pkgs/test/build-deno-package/shell.nix
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cfecdd91ff95b3300e8a4588365f8feec4ce13bf.patch
