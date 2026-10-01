From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.fetchCargoVendor: give each registry its own vendor directory
Date: Thu, 01 Oct 2026 04:16:19 +0000
Message-ID: <568880.patch.817f67ebf61e@nixpkgs.nixlore.dev>
In-Reply-To: <568880@nixpkgs.nixlore.dev>
References: <568880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568880/commits/817f67ebf61e88c55c8ed9e71d2c9e2ed31e3988
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo refuses to define multiple sources for the same directory, so mapping
every registry to `source-registry` made any lockfile with crates.io plus a
custom registry fail to build. Stage and vendor registry tarballs under
`registry-<ind>` / `source-registry-<ind>` instead.

Index 0 is always crates.io, so it keeps the flat layout and existing
cargoHash values stay valid.

Adds tests in pkgs/test covering sparse registries: one against crates.io's
sparse index, one against three local sparse registries with the
`{crate}@{version}`, `{prefix}/{crate}/{version}` and marker-less
`dl` templates.

Assisted-by: opencode (big-pickle)
---
 .../rust/fetch-cargo-vendor-util.py           |  28 ++++++++++++---
 .../basic-sparse/default.nix                  |  15 ++++++++
 .../basic-sparse/package/Cargo.lock           |  16 +++++++++
 .../basic-sparse/package/Cargo.toml           |   7 ++++
 .../basic-sparse/package/src/main.rs          |   4 +++
 .../custom-sparse/default.nix                 |  33 ++++++++++++++++++
 .../custom-sparse/package/.cargo/config.toml  |   4 +++
 .../custom-sparse/package/Cargo.lock          |  30 ++++++++++++++++
 .../custom-sparse/package/Cargo.toml          |  12 +++++++
 .../custom-sparse/package/src/main.rs         |   3 ++
 .../registry/dl/hello@1.0.0.crate             | Bin 0 -> 252 bytes
 .../registry/dl/plain/1.0.0/download          | Bin 0 -> 254 bytes
 .../registry/dl/pr/ef/prefixed/1.0.0/download | Bin 0 -> 256 bytes
 .../custom-sparse/registry/regA/config.json   |   1 +
 .../custom-sparse/registry/regB/config.json   |   1 +
 .../custom-sparse/registry/regC/config.json   |   1 +
 .../rust/test/fetch-cargo-vendor/default.nix  |   8 +++++
 pkgs/test/default.nix                         |   1 +
 18 files changed, 159 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/default.nix
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.lock
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/src/main.rs
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/.cargo/config.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.lock
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/plain/1.0.0/download
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regA/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regB/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regC/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 6611a7730e70..7259ee712b84 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -263,7 +263,7 @@ def make_download_url_for_tarball(pkg: RegistryPackage, dl: str) -> str:
 
 
 def download_crate_tarball(session: requests.Session, url: str, out_path: Path, expected_checksum: str) -> None:
-    out_path.parent.mkdir(exist_ok=True)
+    out_path.parent.mkdir(parents=True, exist_ok=True)
 
     eprint(f"Fetching {url} -> {out_path}")
     calculated_checksum = download_file_with_checksum(session, url, out_path)
@@ -281,6 +281,24 @@ def download_git_tree(url: str, git_sha_rev: str, out_dir: Path) -> None:
     subprocess.check_output(cmd)
 
 
+def tarball_relpath(source: RegistrySource, filename: str) -> Path:
+    # Registry index 0 is always crates.io, no matter whether the lockfile
+    # refers to it via `registry+` or `sparse+`. Keep its tarballs in the flat
+    # `tarballs/` layout so that the cargoHash of existing crates.io-only
+    # packages stays valid.
+    if source.ind == 0:
+        return Path("tarballs") / filename
+    return Path("tarballs") / f"registry-{source.ind}" / filename
+
+
+def make_registry_dir_name(source: RegistrySource) -> str:
+    # Each registry needs its own vendor directory: cargo refuses to define
+    # multiple sources for the same directory.
+    if source.ind == 0:
+        return "source-registry"
+    return f"source-registry-{source.ind}"
+
+
 def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
     lockfile = load_lockfile(lockfile_path)
 
@@ -318,7 +336,7 @@ def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
 
                 checksum = pkg.checksum
                 filename = f'{pkg.name}-{pkg.version}.tar.gz'
-                out_path = out_dir / "tarballs" / filename
+                out_path = out_dir / tarball_relpath(source, filename)
 
                 future = executor.submit(download_crate_tarball, session, url, out_path, checksum)
                 futures.append(future)
@@ -481,7 +499,7 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
                     orig_key=f"original-registry-source-{source.ind}",
                     orig_selector=make_registry_source_selector(source),
                     vendored_key=f"vendored-registry-source-{source.ind}",
-                    vendored_dir="@vendor@/source-registry"
+                    vendored_dir=f"@vendor@/{make_registry_dir_name(source)}"
                 )
             case GitSource():
                 # TODO: support https://github.com/NixOS/nixpkgs/pull/501979 changes
@@ -514,12 +532,12 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
                     json.dump({"files": {}}, f)
 
             case RegistryPackage():
-                crate_out_dir = out_dir / "source-registry" / f"{pkg.name}-{pkg.version}"
+                crate_out_dir = out_dir / make_registry_dir_name(pkg.source) / f"{pkg.name}-{pkg.version}"
                 crate_out_dir.parent.mkdir(exist_ok=True)
 
                 filename = f"{pkg.name}-{pkg.version}.tar.gz"
 
-                tarball_path = vendor_staging_dir / "tarballs" / filename
+                tarball_path = vendor_staging_dir / tarball_relpath(pkg.source, filename)
 
                 extract_crate_tarball_contents(tarball_path, crate_out_dir)
 
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/default.nix b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/default.nix
new file mode 100644
index 000000000000..7b94264de7cb
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/default.nix
@@ -0,0 +1,15 @@
+{ rustPlatform }:
+
+rustPlatform.buildRustPackage {
+  pname = "basic-sparse";
+  version = "0.1.0";
+
+  src = ./package;
+
+  cargoHash = "sha256-HYkIKsBXiMx630KFIVOBIkL2TwVWRcNj6DuVdYWcQ8U=";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/basic-sparse
+  '';
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.lock b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.lock
new file mode 100644
index 000000000000..be869807cd2e
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.lock
@@ -0,0 +1,16 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 3
+
+[[package]]
+name = "basic-sparse"
+version = "0.1.0"
+dependencies = [
+ "itoa",
+]
+
+[[package]]
+name = "itoa"
+version = "1.0.18"
+source = "sparse+https://index.crates.io/"
+checksum = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.toml b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.toml
new file mode 100644
index 000000000000..eb0ca475a360
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.toml
@@ -0,0 +1,7 @@
+[package]
+name = "basic-sparse"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
+itoa = "1.0.18"
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/src/main.rs b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/src/main.rs
new file mode 100644
index 000000000000..15db9d9295f2
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/src/main.rs
@@ -0,0 +1,4 @@
+fn main() {
+    let mut buffer = itoa::Buffer::new();
+    println!("{}", buffer.format(42));
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix
new file mode 100644
index 000000000000..2a33a9523552
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix
@@ -0,0 +1,33 @@
+{ rustPlatform, python3 }:
+
+# Exercises fetchCargoVendor against self-hosted sparse registries, served
+# locally from ./registry over http://127.0.0.1:18080 while the vendored-deps
+# staging derivation performs the fetches. Covers fetching the registry
+# config.json to derive download URLs and the `{crate}@{version}`, `{prefix}`
+# and marker-less download URL templates.
+
+rustPlatform.buildRustPackage {
+  pname = "custom-sparse";
+  version = "0.1.0";
+
+  src = ./package;
+
+  cargoHash = "sha256-jGGACWj9xfLuYaGRDk3h71+1pUtyW+HtBpMM1AFB6Yc=";
+
+  depsExtraArgs = {
+    nativeBuildInputs = [ python3 ];
+    preBuild = ''
+      python3 -m http.server 18080 --directory ${./registry} >/dev/null 2>&1 &
+      server_pid=$!
+      trap 'kill $server_pid 2>/dev/null || true' EXIT
+    '';
+    postBuild = ''
+      kill $server_pid 2>/dev/null || true
+    '';
+  };
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/custom-sparse
+  '';
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/.cargo/config.toml b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/.cargo/config.toml
new file mode 100644
index 000000000000..d2fa4a37b444
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/.cargo/config.toml
@@ -0,0 +1,4 @@
+[registries]
+regA = { index = "sparse+http://127.0.0.1:18080/regA/" }
+regB = { index = "sparse+http://127.0.0.1:18080/regB/" }
+regC = { index = "sparse+http://127.0.0.1:18080/regC/" }
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.lock b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.lock
new file mode 100644
index 000000000000..2563c6b60c02
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.lock
@@ -0,0 +1,30 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 3
+
+[[package]]
+name = "custom-sparse"
+version = "0.1.0"
+dependencies = [
+ "hello 1.0.0 (sparse+http://127.0.0.1:18080/regA/)",
+ "plain",
+ "prefixed",
+]
+
+[[package]]
+name = "hello"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regA/"
+checksum = "c41d04a74654a47862df81b40e32656c4be8b0af5b31564aa0464151377821af"
+
+[[package]]
+name = "plain"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regC/"
+checksum = "1f1762c2868f523f8b0ed51315c7e4d90258cbf2147ec9e0617b4c5d9fb7997e"
+
+[[package]]
+name = "prefixed"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regB/"
+checksum = "9d10ffdd12dd2751a2d015a40e17963139a484414d77cd0592a504bd96b46479"
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
new file mode 100644
index 000000000000..004ed0dc2dce
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
@@ -0,0 +1,12 @@
+[package]
+name = "custom-sparse"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
+# Three registries, each with a different `dl` template in its config.json:
+# regA uses `{crate}@{version}`, regB uses `{prefix}/{crate}/{version}`, regC
+# specifies no markers so `/{crate}/{version}/download` gets appended.
+hello = { version = "1.0.0", registry = "regA" }
+prefixed = { version = "1.0.0", registry = "regB" }
+plain = { version = "1.0.0", registry = "regC" }
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
new file mode 100644
index 000000000000..98fe566900f6
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
@@ -0,0 +1,3 @@
+fn main() {
+    println!("{} {} {}", hello::answer(), prefixed::doubled(), plain::tripled());
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate
new file mode 100644
index 0000000000000000000000000000000000000000..ef90c48d5728e1a6f4ead1525241aa76b796ed90
GIT binary patch
literal 252
zcmb2|=3oE;Cg!(S_xc?+5MfO?U)i<V$G{}!e_GSh{y@VWYcrKEE!i}=%wdmp?hyu8
z9uE}`i~B`ucgy{*kbbpm?#U+ZeS*plCttdiI4|bhL!GV3Pp71o-<v*dse-oJh2`hm
zl|K6C-hX2Mz3{SF?C#b3?d#LeJpVcUS?#|dskJPIpXBc*y$|oN6Mnb(*n6hCL3VdK
zY^+;mtlDOo-*$UqdSYzpdg-HH&t^8*fBhF6)BB0NX6Jv^)srs%x1U%atJ^(8?Opv_
zyD#?HU;c}H`#VWa>XWZkTSckwX6sj57pWU{&Aa#k<UIu5e~kO(K37`?4F(1Pg70?;

literal 0
HcmV?d00001

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/plain/1.0.0/download b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/plain/1.0.0/download
new file mode 100644
index 0000000000000000000000000000000000000000..810cf37329e8a1da7f253e27672e658d9aa3df33
GIT binary patch
literal 254
zcmb2|=3oE;Cg!(S_xc?+5MfO?U)i<VCpDw$?T_@P*5fNA?pzBI%M`No6u(lwyw}P>
zl}$y6WlsLiYq9;ccf#zhc}Er;)HW2fD?Zlq`Au10dSp~snB=zUdyREiB@LSwzOGdg
z`XBOJ@4x%}Z@w4J+h6_uygjOZ-u}z-pQi^+_YzS4e{yZ~{@RbfKTNs$PvFJ8PaoZ$
z+%#OGXZAJK_+Fn4_wF0<=3P_I7&F$t`dgl9eNz6z(|^;~$SnR}uk>Fluj|U$JO6)~
z)kj)&|C_J+KhgQT=~vBdp*M8jW&Ct-Uio6`l1(K}$C*JsgyTO#`7F<Gbu(x%FaQ8c
Cws<)J

literal 0
HcmV?d00001

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download
new file mode 100644
index 0000000000000000000000000000000000000000..005b3dc2341ee4f993e45ed28ff8bc9635de770f
GIT binary patch
literal 256
zcmb2|=3oE;Cg!(SH|8}Ph_D8nuQ@6lY~5lb-Mo8=xBcQ*2~ENag&f#cd4>Mp%cANm
zl)6%AmD+cm^Hs06u9tovc69mabfZTd&mT!uBuq+~)BM<SUh14pUZICxZkWC%g4^o|
z%dc&l=Xu;&`OM(I`0MMXSFX<fbm-^usQKsb&sh9t>J^=iiT|(eH7om>cm192iZ{nD
zHXZug%hAmL{Pv=C+fIKhYiT^)owq%3O^O7^j+Ni<|9blLe?$D2{f36W{`Y^<@7DSB
zcFJG*`QPlNzx-GE`CW3Y)~VNa+OhvWcx+C8mFyb-WywqFzkDDs!tsarKMXVe%8D~+
HFfafBuLOd+

literal 0
HcmV?d00001

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regA/config.json b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regA/config.json
new file mode 100644
index 000000000000..547ff9011cb4
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regA/config.json
@@ -0,0 +1 @@
+{"dl": "http://127.0.0.1:18080/dl/{crate}@{version}.crate"}
\ No newline at end of file
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regB/config.json b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regB/config.json
new file mode 100644
index 000000000000..75021dbf651a
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regB/config.json
@@ -0,0 +1 @@
+{"dl": "http://127.0.0.1:18080/dl/{prefix}/{crate}/{version}/download"}
\ No newline at end of file
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regC/config.json b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regC/config.json
new file mode 100644
index 000000000000..35ac23183170
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regC/config.json
@@ -0,0 +1 @@
+{"dl": "http://127.0.0.1:18080/dl"}
\ No newline at end of file
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix b/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix
new file mode 100644
index 000000000000..bff4d6753a34
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+
+# Build like this from nixpkgs root:
+# $ nix-build -A tests.fetchCargoVendor
+{
+  basicSparse = callPackage ./basic-sparse { };
+  customSparse = callPackage ./custom-sparse { };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index d872ec067a7c..b9fd3f829db9 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -183,6 +183,7 @@ in
 
   buildRustCrate = recurseIntoAttrs (callPackage ../build-support/rust/build-rust-crate/test { });
   importCargoLock = recurseIntoAttrs (callPackage ../build-support/rust/test/import-cargo-lock { });
+  fetchCargoVendor = recurseIntoAttrs (callPackage ../build-support/rust/test/fetch-cargo-vendor { });
 
   vim = callPackage ./vim { };
 
