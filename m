From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.fontforge-ref-sel-util: init at 0.1.4
Date: Fri, 22 May 2026 18:15:20 +0000
Message-ID: <523106.patch.c2ea41b3e9b0@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/c2ea41b3e9b07051f77e58d9ce65ec922d585814
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fontforge-ref-sel-util/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/fontforge-ref-sel-util/default.nix

diff --git a/pkgs/development/python-modules/fontforge-ref-sel-util/default.nix b/pkgs/development/python-modules/fontforge-ref-sel-util/default.nix
new file mode 100644
index 000000000000..162549e73bd3
--- /dev/null
+++ b/pkgs/development/python-modules/fontforge-ref-sel-util/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fontforge-ref-sel-util";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mihailjp";
+    repo = "fontforge-ref-sel-util";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qMwrcnt6LNEzOPDfibXkN5CYnkboMes4W9oHX9bTSBA=";
+  };
+
+  build-system = [ setuptools ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FontForge utility plugin on references and selections";
+    homepage = "https://github.com/MihailJP/fontforge-ref-sel-util";
+    changelog = "https://github.com/MihailJP/fontforge-ref-sel-util/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      acidbong
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8b09738955a..4ac1c7b63fb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5928,6 +5928,8 @@ self: super: with self; {
     }
   );
 
+  fontforge-ref-sel-util = callPackage ../development/python-modules/fontforge-ref-sel-util { };
+
   fontmake = callPackage ../development/python-modules/fontmake { };
 
   fontmath = callPackage ../development/python-modules/fontmath { };
