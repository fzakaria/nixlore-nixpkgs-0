From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ocamlPackages.base32: init at 1.0.0
Date: Mon, 24 Aug 2026 13:35:48 +0000
Message-ID: <556069.patch.960f7afba874@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/960f7afba87400a5012af65626c54b84a6c4f38e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/base32/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/base32/default.nix

diff --git a/pkgs/development/ocaml-modules/base32/default.nix b/pkgs/development/ocaml-modules/base32/default.nix
new file mode 100644
index 000000000000..90af565bb035
--- /dev/null
+++ b/pkgs/development/ocaml-modules/base32/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromCodeberg,
+  nix-update-script,
+  alcotest,
+  qcheck,
+  qcheck-alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "base32";
+  version = "1.0.0";
+
+  src = fetchFromCodeberg {
+    owner = "pukkamustard";
+    repo = "ocaml-base32";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YREcrUF2EdNjO+8W4rNbELh+yH5DlLFsbeiEbtmjijE=";
+  };
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    qcheck
+    qcheck-alcotest
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Base32 for Ocaml";
+    homepage = "https://codeberg.org/pukkamustard/ocaml-base32";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8b2b8444025f..49f6640ddccc 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -113,6 +113,8 @@ let
           inherit (pkgs.llvmPackages) llvm;
         };
 
+        base32 = callPackage ../development/ocaml-modules/base32 { };
+
         base64 = callPackage ../development/ocaml-modules/base64 { };
 
         batteries = callPackage ../development/ocaml-modules/batteries { };
