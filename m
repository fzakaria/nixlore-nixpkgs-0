From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obelisk: migrate to by-name
Date: Tue, 19 May 2026 21:47:23 +0000
Message-ID: <522078.patch.fbf4cf257269@nixpkgs.nixlore.dev>
In-Reply-To: <522078@nixpkgs.nixlore.dev>
References: <522078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522078/commits/fbf4cf2572696c9ddf55751a44009ec415a2ba25
X-GitHub-Login: guylamar2006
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
index d5e551257992..4390e97a9eef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5750,8 +5750,6 @@ with pkgs;
     sdk = true;
   };
 
-  obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
-
   openai = with python3Packages; toPythonApplication openai;
 
   openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
