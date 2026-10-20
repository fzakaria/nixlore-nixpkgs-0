From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: vendored Java CA keystores
Date: Tue, 20 Oct 2026 20:46:49 +0000
Message-ID: <576543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576543
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576475. Related to: #576485.

Packages in NixOS 26.05 that ship their own CA trust store as: **java keystore**. They do not get `cacert` updates, such as the removal of distrusted roots. The list comes from the scanner at https://github.com/zimbatm/nix-cacert-scan (run it on your own closure with `nix run github:zimbatm/nix-cacert-scan -- /run/current-system`).

**Fix:** Generate the keystore from `${cacert}/etc/ssl/certs/ca-bundle.crt` at build time with `jre-generate-cacerts`, as openjdk does (#576518), or point the program at a store built that way. `cacert` has no Java keystore output.

When you fix a package, tick its entry and add the PR number. "ECC G3" in the scan means the store trusts `emSign ECC Root CA - G3`; "stale bundle" means the store is older than the emSign roots. "trusts AAA" means the store trusts Sectigo `AAA Certificate Services` as a root; AAA cross-signed the eight compromised intermediates (valid until 2028), so such a store is affected even when it is stale and has no ECC G3.

- [x] **corretto11** — `/lib/corretto/lib/security/cacerts` · trusts AAA — #577594
- [x] **corretto17** — `/lib/corretto/lib/security/cacerts` · trusts AAA — #577594
- [x] **corretto21** — `/lib/corretto/lib/security/cacerts` · trusts AAA — #577594
- [x] **corretto25** — `/lib/corretto/lib/security/cacerts` · trusts AAA — #577594
- [x] **eclipse-committers** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-cpp** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-dsl** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-embedcpp** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-java** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-jee** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-modeling** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [x] **eclipse-rcp** — `/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_21.0.10.v20260205-0638/jre/lib/security/cacerts` (+1 more) — #577595
- [ ] **ed-odyssey-materials-helper** — `/share/ed-odyssey-materials-helper/lib/runtime/lib/security/cacerts` · trusts AAA
- [x] **frostwire** — `/share/java/jre/lib/security/cacerts` · trusts AAA — #577810
- [x] **graalvm-ce** — `/lib/security/cacerts` · trusts AAA — #577604
- [x] **jabref** — `/share/java/jabref/resources/main/ssl/truststore.jks` · stale bundle, no ECC G3 · trusts AAA — #577763
- [ ] **java-language-server** — `/share/java/java-language-server/linux/lib/security/cacerts` · trusts AAA
- [x] **jetbrains-jdk** — `/lib/openjdk/lib/security/cacerts` · trusts AAA — #577767
- [x] **jetbrains-jdk-jcef** — `/lib/openjdk/lib/security/cacerts` · trusts AAA — #577767
- [ ] **jextract** — `/opt/jextract/runtime/lib/security/cacerts` · trusts AAA
- [x] **olvid** — `/lib/security/cacerts` · trusts AAA — #577809
- [x] **openjdk** — `/lib/openjdk/lib/security/cacerts` (+1 more) · trusts AAA — #576518
- [x] **openjdk-headless** — `/lib/openjdk/lib/security/cacerts` (+1 more) · trusts AAA — #576518
- [x] **openjdk-minimal-jre** — `/lib/security/cacerts` · trusts AAA — #576518
- [ ] **processing** — `/lib/runtime/lib/security/cacerts` · trusts AAA
- [ ] **schildi-revenge** — `/lib/runtime/lib/security/cacerts` · trusts AAA
- [x] **scilab-bin** — `/thirdparty/java/lib/security/cacerts` · trusts AAA — #577770
- [ ] **semeru-bin** — `/lib/security/cacerts` (+1 more) · trusts AAA
- [ ] **semeru-jre-bin** — `/lib/security/cacerts` · trusts AAA
- [ ] **stirling-pdf-desktop** — `/lib/Stirling PDF/runtime/jre/lib/security/cacerts` · trusts AAA
- [x] **temurin-bin** — `/lib/security/cacerts` (+1 more) — #577094
- [x] **temurin-jre-bin** — `/lib/security/cacerts` — #577094
- [x] **tlaplus-toolbox** — `/libexec/toolbox/plugins/org.lamport.openjdk.linux.x86_64_14.0.1.7/jre/lib/security/cacerts` · stale bundle, no ECC G3 · trusts AAA — #577600
- [x] **tracecompass** — `/trace-compass/plugins/org.eclipse.justj.openjdk.hotspot.jre.minimal.stripped.linux.x86_64_21.0.9.v20251105-0741/jre/lib/security/cacerts` — #577599
- [x] **vscode-extension-valentjn-vscode-ltex** — `/share/vscode/extensions/valentjn.vscode-ltex/lib/ltex-ls-15.2.0/jdk-11.0.12+7/lib/security/cacerts` · trusts AAA — #577782
- [ ] **weasis** — `/opt/Weasis/lib/runtime/lib/security/cacerts` · trusts AAA
- [x] **zulu-ca-jdk** — `/lib/security/cacerts` (+1 more) · trusts AAA — #577093

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576543
