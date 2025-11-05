From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust-advisory-db: init at 0-unstable-2026-10-28
Date: Wed, 05 Nov 2025 17:19:13 +0000
Message-ID: <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881/commits/0208aab9b45d1888b68bf95297f40558a9c55411
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-advisory-db/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-advisory-db/package.nix

diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
new file mode 100644
index 000000000000..ed290ff2b072
--- /dev/null
+++ b/pkgs/by-name/ru/rust-advisory-db/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "rust-advisory-db";
+  version = "0-unstable-2026-10-28";
+
+  src = fetchFromGitHub {
+    owner = "rustsec";
+    repo = "advisory-db";
+    rev = "40f5be6fb12ed93fc591bf4ab23b7d793b3f2239";
+    hash = "sha256-aZHFFhnurUQaXWiJLyFSX+8jEHJ7ZRkC94S6NlChod0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . "$out"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Repository of security advisories filed against Rust crates";
+    homepage = "https://rustsec.org/advisories/";
+    downloadPage = "https://github.com/rustsec/advisory-db";
+    maintainers = [ lib.maintainers.RossSmyth ];
+    license = lib.licenses.cc0;
+  };
+}
