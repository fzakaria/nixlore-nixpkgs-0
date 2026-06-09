From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] obelisk: migrate to by-name
Date: Tue, 09 Jun 2026 00:30:12 +0000
Message-ID: <529715.patch.89f93c1dfba1@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/89f93c1dfba1400c9c9e89e3f8c42a610d35b5a1
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obelisk/package.nix           | 29 ++++++++++++++++++
 .../tools/ocaml/obelisk/default.nix           | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 29 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/ob/obelisk/package.nix
 delete mode 100644 pkgs/development/tools/ocaml/obelisk/default.nix

diff --git a/pkgs/by-name/ob/obelisk/package.nix b/pkgs/by-name/ob/obelisk/package.nix
new file mode 100644
index 000000000000..5b1d2fb1d24d
--- /dev/null
+++ b/pkgs/by-name/ob/obelisk/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "obelisk";
+  version = "0.8.1";
+  src = fetchFromGitHub {
+    owner = "Lelio-Brun";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = with ocamlPackages; [ menhir ];
+  buildInputs = with ocamlPackages; [ re ];
+
+  meta = {
+    description = "Simple tool which produces pretty-printed output from a Menhir parser file (.mly)";
+    mainProgram = "obelisk";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    homepage = "https://github.com/Lelio-Brun/Obelisk";
+  };
+}
diff --git a/pkgs/development/tools/ocaml/obelisk/default.nix b/pkgs/development/tools/ocaml/obelisk/default.nix
deleted file mode 100644
index 7a24d014a733..000000000000
--- a/pkgs/development/tools/ocaml/obelisk/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-  menhir,
-}:
-
-ocamlPackages.buildDunePackage rec {
-  pname = "obelisk";
-  version = "0.8.1";
-  src = fetchFromGitHub {
-    owner = "Lelio-Brun";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ menhir ];
-  buildInputs = with ocamlPackages; [ re ];
-
-  meta = {
-    description = "Simple tool which produces pretty-printed output from a Menhir parser file (.mly)";
-    mainProgram = "obelisk";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-    homepage = "https://github.com/Lelio-Brun/Obelisk";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f589c59e3480..d1ec03dae34b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5514,8 +5514,6 @@ with pkgs;
     sdk = true;
   };
 
-  obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
-
   openai = with python3Packages; toPythonApplication openai;
 
   openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
