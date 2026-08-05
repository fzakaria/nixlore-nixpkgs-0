From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.fetchCargoVendor: support sparse registries
Date: Wed, 05 Aug 2026 20:31:48 +0000
Message-ID: <549664.patch.4651bcfe9a6d@nixpkgs.nixlore.dev>
In-Reply-To: <549664@nixpkgs.nixlore.dev>
References: <549664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549664/commits/4651bcfe9a6ddf547d310955854b0c3d993e0ef9
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (qwen3.8-max)
---
 .../rust/fetch-cargo-vendor-util.py           | 111 +++++++++++++++---
 .../basic-sparse/default.nix                  |  15 +++
 .../basic-sparse/package/Cargo.lock           |  16 +++
 .../basic-sparse/package/Cargo.toml           |   7 ++
 .../basic-sparse/package/src/main.rs          |   4 +
 .../custom-sparse/default.nix                 |  34 ++++++
 .../custom-sparse/package/.cargo/config.toml  |   4 +
 .../custom-sparse/package/Cargo.lock          |  30 +++++
 .../custom-sparse/package/Cargo.toml          |  11 ++
 .../custom-sparse/package/src/main.rs         |   3 +
 .../registry/dl/hello/1.0.0/download          | Bin 0 -> 287 bytes
 .../registry/dl/hello@1.0.0.crate             | Bin 0 -> 286 bytes
 .../registry/dl/pr/ef/prefixed/1.0.0/download | Bin 0 -> 289 bytes
 .../custom-sparse/registry/regA/config.json   |   1 +
 .../custom-sparse/registry/regB/config.json   |   1 +
 .../custom-sparse/registry/regC/config.json   |   1 +
 .../rust/test/fetch-cargo-vendor/default.nix  |   8 ++
 pkgs/test/default.nix                         |   1 +
 18 files changed, 231 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/default.nix
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.lock
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/Cargo.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/basic-sparse/package/src/main.rs
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/.cargo/config.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.lock
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello/1.0.0/download
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regA/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regB/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/regC/config.json
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 825f07b175ee..976bcd101e5e 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -62,29 +62,104 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
     return checksum
 
 
-def get_download_url_for_tarball(pkg: dict[str, Any]) -> str:
-    # TODO: support other registries
-    #       maybe fetch config.json from the registry root and get the dl key
-    #       See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
-    if pkg["source"] != "registry+https://github.com/rust-lang/crates.io-index":
-        raise Exception("Only the default crates.io registry is supported.")
+CRATES_IO_SOURCES = [
+    "registry+https://github.com/rust-lang/crates.io-index",
+    "sparse+https://index.crates.io/",
+]
 
+registry_config_cache: dict[str, dict[str, Any]] = {}
+
+
+def get_registry_config(session: requests.Session, index_url: str) -> dict[str, Any]:
+    if index_url not in registry_config_cache:
+        url = f"{index_url.rstrip("/")}/config.json"
+
+        response = session.get(url)
+        if not response.ok:
+            raise Exception(f"Failed to fetch registry config from {url}. Status code: {response.status_code}")
+
+        try:
+            config = response.json()
+        except ValueError as e:
+            raise Exception(f"Failed to parse registry config from {url}.") from e
+
+        if not isinstance(config, dict) or not isinstance(config.get("dl"), str):
+            raise Exception(f"Registry config from {url} is missing a valid `dl` key.")
+
+        registry_config_cache[index_url] = config
+
+    return registry_config_cache[index_url]
+
+
+def make_dep_path(dep_name: str, prefix_only: bool) -> str:
+    # Mirrors cargo_util::registry::make_dep_path from cargo.
+    (slash, name) = ("", "") if prefix_only else ("/", dep_name)
+    if len(dep_name) == 1:
+        return f"1{slash}{name}"
+    if len(dep_name) == 2:
+        return f"2{slash}{name}"
+    if len(dep_name) == 3:
+        return f"3/{dep_name[:1]}{slash}{name}"
+    return f"{dep_name[:2]}/{dep_name[2:4]}{slash}{name}"
+
+
+def registry_slug(source: str) -> str:
+    # Filesystem-safe, unique directory name per registry source, so that
+    # tarballs of the same crate name/version from different registries
+    # don't collide.
+    return re.sub(r"[^A-Za-z0-9._-]", "_", source)
+
+
+def tarball_relpath(source: str, filename: str) -> Path:
+    # crates.io sources keep the historical flat `tarballs/` layout, so that
+    # existing cargoHash values (hash of the staging output) stay valid.
+    if source in CRATES_IO_SOURCES:
+        return Path("tarballs") / filename
+    return Path("tarballs") / registry_slug(source) / filename
+
+
+def get_download_url_for_tarball(session: requests.Session, pkg: dict[str, Any]) -> str:
     # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
     # rate limit on the API servers.
-    return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
+    if pkg["source"] in CRATES_IO_SOURCES:
+        return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
+
+    # See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
+    if pkg["source"].startswith("sparse+"):
+        index_url = pkg["source"][len("sparse+"):]
+        config = get_registry_config(session, index_url)
+
+        dl = config["dl"]
+        if "{sha256-checksum}" in dl:
+            raise Exception(f"Registry config from {index_url} uses the unsupported `{{sha256-checksum}}` download URL template.")
+
+        # Mirrors cargo's behavior: if any marker is present they are all
+        # substituted, otherwise `/{crate}/{version}/download` is appended.
+        if any(marker in dl for marker in ("{crate}", "{version}", "{prefix}", "{lowerprefix}")):
+            prefix = make_dep_path(pkg["name"], prefix_only=True)
+            return (
+                dl.replace("{crate}", pkg["name"])
+                .replace("{version}", pkg["version"])
+                .replace("{prefix}", prefix)
+                .replace("{lowerprefix}", prefix.lower())
+            )
+        return f"{dl.rstrip("/")}/{pkg["name"]}/{pkg["version"]}/download"
+
+    raise Exception(f"Only the default crates.io registry and sparse registries are supported. Can't process source: {pkg["source"]}.")
 
 
 def download_tarball(session: requests.Session, pkg: dict[str, Any], out_dir: Path) -> None:
 
-    url = get_download_url_for_tarball(pkg)
+    url = get_download_url_for_tarball(session, pkg)
     filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
 
     # TODO: allow legacy checksum specification, see importCargoLock for example
     #       also, don't forget about the other usage of the checksum
     expected_checksum = pkg["checksum"]
 
-    tarball_out_dir = out_dir / "tarballs" / filename
-    eprint(f"Fetching {url} -> tarballs/{filename}")
+    tarball_out_dir = out_dir / tarball_relpath(pkg["source"], filename)
+    eprint(f"Fetching {url} -> {tarball_out_dir.relative_to(out_dir)}")
+    tarball_out_dir.parent.mkdir(parents=True, exist_ok=True)
 
     calculated_checksum = download_file_with_checksum(session, url, tarball_out_dir)
 
@@ -142,7 +217,7 @@ def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
 
         if source.startswith("git+"):
             git_packages.append(pkg)
-        elif source.startswith("registry+"):
+        elif source.startswith("registry+") or source.startswith("sparse+"):
             registry_packages.append(pkg)
         else:
             raise Exception(f"Can't process source: {source}.")
@@ -277,7 +352,14 @@ def make_git_source_selector(source_info: GitSourceInfo) -> dict[str, str]:
 
 
 def make_registry_source_selector(source: str) -> dict[str, str]:
-    registry = source[9:] if source.startswith("registry+") else source
+    if source.startswith("registry+"):
+        registry = source[len("registry+"):]
+    elif source.startswith("sparse+"):
+        # cargo expects the `sparse+` prefix to be retained for source replacement
+        registry = source
+    else:
+        raise Exception(f"Can't process source: {source}.")
+
     selector = {}
     selector["registry"] = registry
     return selector
@@ -393,10 +475,7 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
         elif source.startswith("registry+") or source.startswith("sparse+"):
             filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
 
-            # TODO: change this when non-crates-io registries are supported
-            dir_name = "tarballs"
-
-            tarball_path = vendor_staging_dir / dir_name / filename
+            tarball_path = vendor_staging_dir / tarball_relpath(source, filename)
 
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
index 000000000000..62894d1a4718
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/default.nix
@@ -0,0 +1,34 @@
+{ rustPlatform, python3 }:
+
+# Exercises fetchCargoVendor against self-hosted sparse registries, served
+# locally from ./registry over http://127.0.0.1:18080 while the vendored-deps
+# staging derivation performs the fetches. Covers fetching the registry
+# config.json to derive download URLs, the `{crate}@{version}` and `{prefix}`
+# download URL templates, and storing tarballs of the same crate from
+# different registries in separate directories.
+
+rustPlatform.buildRustPackage {
+  pname = "custom-sparse";
+  version = "0.1.0";
+
+  src = ./package;
+
+  cargoHash = "sha256-8R94RKR1YWlrVWpmZ7pPUJcA/uXrqVKB79fUl+EZLDA=";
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
index 000000000000..52fe8d385f37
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
+ "hello 1.0.0 (sparse+http://127.0.0.1:18080/regC/)",
+ "prefixed",
+]
+
+[[package]]
+name = "hello"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regA/"
+checksum = "bd4a18eae21a8b06595110e95da8b797e4566422a5242089440833fed594cb5c"
+
+[[package]]
+name = "hello"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regC/"
+checksum = "de9e216bfa2d0a168613398a488fd569d9422467be5f8609eaebe806f83d43f9"
+
+[[package]]
+name = "prefixed"
+version = "1.0.0"
+source = "sparse+http://127.0.0.1:18080/regB/"
+checksum = "72f5ef467f7d83f41413ef18279ea253ceb6ea404ebd0b38915b06d770840f53"
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
new file mode 100644
index 000000000000..f7b0ee249108
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/Cargo.toml
@@ -0,0 +1,11 @@
+[package]
+name = "custom-sparse"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
+# Two registries (regA, regC) both publish `hello@1.0.0` with different
+# content; the second one is consumed through a rename.
+hello = { version = "1.0.0", registry = "regA" }
+hello-alt = { package = "hello", version = "1.0.0", registry = "regC" }
+prefixed = { version = "1.0.0", registry = "regB" }
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
new file mode 100644
index 000000000000..9986889618de
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/package/src/main.rs
@@ -0,0 +1,3 @@
+fn main() {
+    println!("{} {} {}", hello::answer(), hello_alt::answer(), prefixed::doubled());
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello/1.0.0/download b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello/1.0.0/download
new file mode 100644
index 0000000000000000000000000000000000000000..57fd4b76d3b5af800577f80a860262c3bae654ec
GIT binary patch
literal 287
zcmb2|=3oE==C@ZJ{hJLW*b>hD>C&I`#o$lWt)ffa_J=E8Y%}WMnZ{IQ@UMLP!$tw|
zWR{+fwR*m@)c#J|zURq0o!3)4ET7FzP^+1eb$9);_{ddtZ&{sAyKFY>6k+7n?B(z{
zZ+ao%`j%_LtkL1O)|~D3e%^O{Q%+~&w5j}`_HVBXKc2f+fBD|WA{zo<75!T&^>qD`
z35*}NB-gx~|NMW!hS}=7i~AE(zxU;7TJ7)9s43g0`Rdh{;yT&D7u#HaZ&Z%#()jcC
z=ELW0_v;^<Z~nu)@BV+zY`6dViF4{B*CgNfsXjja@BAf?|B1UT{6D?m#kDD+DXX6y
l{kb|j>Tck4k1ExJKKUyuz##x58umYueY?0Ql|h4n0RW$%j#B^t

literal 0
HcmV?d00001

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/hello@1.0.0.crate
new file mode 100644
index 0000000000000000000000000000000000000000..8faf36b76cf7fb0c71da32fb23d39fca789ef766
GIT binary patch
literal 286
zcmb2|=3oE==C@bR`ZYU<us(?VEMmT<B+%-A?8{~Si7`I67Yb;aFuyqT<K4EStcqsG
zI3ynbG@I<BHgoozhZBA-S|O(NkTZT$=ZDEt4ew^{p6Y#ft*ly4NL%#kB?&PenXJmj
zR~>3|@9uCoQns%kbMn*c=jQe;eJR6yR{QnS{bh;qs=lQf$M!y!*>Lq&)jw_96Y<`P
zk{=6?|F~m+{{O=l+x+w1%P+npYjZcSrc$u*%Nysp;ZG}{f3kXX;{B&*$?ip(k6vs~
zZ=e6V{(tEWzfb%>>i%ozS^TQ!JN&1+W^zl_9qWB>>QmeQ>aTJ7fBxZ(JPqBGQ@?ie
kn{VH;V|kcom8$MbUS5810KkY3>3f*(JDkX6&|qKy02>92FaQ7m

literal 0
HcmV?d00001

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download b/pkgs/build-support/rust/test/fetch-cargo-vendor/custom-sparse/registry/dl/pr/ef/prefixed/1.0.0/download
new file mode 100644
index 0000000000000000000000000000000000000000..96e92a329876d2a7af14e7378733bc9c483b9695
GIT binary patch
literal 289
zcmb2|=3oE==C@bR`n4E{us&E<*(DveOG4*w>0)X5!#gybB|CX0FdaMc<K4LqJs0(3
zClY#|-!{pd^+j#D%&iCApAJ4>ZSs)QKKb~8@-^2UXC0f$ZMsf*T9%@zxm(wik0B9@
zC0;J}F*YpO%k84`eX91a+n+A%yt{ExMACxPt?xhYFG{?uQoDI=+MZ<j4S}x;{$2C?
z6dqRKR&z{}@7MF6@!RuipPT(tTXpx^W!9tl`bvH8YG0gMb}xV5o<56Dl{fdl<IuZg
z@$2o!hwW<j>&35q{?EMc{{Nut&VTWT)PIJjPHV|KX1(uC{m+H}dpExLue!zA&DFQk
mIA!X2f4|I9&t{P?9?!exU3d=;12|EC)cB}4Zz_WZ0|NjGY>%7(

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
index 35f3f2c8aa82..459c70ae6ae2 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -183,6 +183,7 @@ in
 
   buildRustCrate = recurseIntoAttrs (callPackage ../build-support/rust/build-rust-crate/test { });
   importCargoLock = recurseIntoAttrs (callPackage ../build-support/rust/test/import-cargo-lock { });
+  fetchCargoVendor = recurseIntoAttrs (callPackage ../build-support/rust/test/fetch-cargo-vendor { });
 
   vim = callPackage ./vim { };
 
