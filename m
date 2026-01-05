From: "saylesss88" <saylesss87@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-nix-repl: init at 0.5.7
Date: Mon, 05 Jan 2026 14:42:29 +0000
Message-ID: <477175.patch.51afa884c418@nixpkgs.nixlore.dev>
In-Reply-To: <477175@nixpkgs.nixlore.dev>
References: <477175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477175/commits/51afa884c418ddc6f48388f3bbd901c34d69d31a
X-GitHub-Login: saylesss88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-nix-repl/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-nix-repl/package.nix

diff --git a/pkgs/by-name/md/mdbook-nix-repl/package.nix b/pkgs/by-name/md/mdbook-nix-repl/package.nix
new file mode 100644
index 000000000000..f48d02ed7b2f
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-nix-repl/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-nix-repl";
+  version = "0.5.7";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-vLEWrR10AP0xl33RXtafdepAoEF2DZ4DlyXvThqSN1M=";
+  };
+
+  cargoHash = "sha256-+KjD2PuHOQIDoJrramlLkUO6sHHlNiTwOo/Ogs0OshY=";
+
+  nativeInstallCheckInuts = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "mdBook preprocessor to provide nix-repl functionality within mdbook";
+    mainProgram = "mdbook-nix-repl";
+    homePage = "https://github.com/saylesss88/mdbook-nix-repl";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.saylesss88 ];
+  };
+}
