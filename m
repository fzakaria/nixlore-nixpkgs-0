From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] unidecode: init at 0.5.0
Date: Thu, 21 May 2026 18:32:43 +0000
Message-ID: <522751.patch.ebd692d9d57c@nixpkgs.nixlore.dev>
In-Reply-To: <522751@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751/commits/ebd692d9d57c893b5bebc34347eff6ca84cbbe28
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/unidecode/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/unidecode/default.nix

diff --git a/pkgs/development/ocaml-modules/unidecode/default.nix b/pkgs/development/ocaml-modules/unidecode/default.nix
new file mode 100644
index 000000000000..b6189a1dcd5e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/unidecode/default.nix
@@ -0,0 +1,25 @@
+{
+  buildDunePackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildDunePackage {
+  pname = "unidecode";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "geneweb";
+    repo = "unidecode";
+    rev = "v0.5.0";
+    hash = "sha256-lz58gNITK9IG44pvoIVaMBt21mjDXA2avaL8Wmp/z8s=";
+  };
+
+  meta = with lib; {
+    description = "Unicode transliteration library";
+    homepage = "https://github.com/geneweb/unidecode";
+    license = licenses.lgpl21Only;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = [ lib.maintainers.darkone ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 08141f0afdd9..10fb83f90d55 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2197,6 +2197,8 @@ let
 
         ulex = callPackage ../development/ocaml-modules/ulex { };
 
+        unidecode = callPackage ../development/ocaml-modules/unidecode { };
+
         unionFind = callPackage ../development/ocaml-modules/unionFind { };
 
         unisim_archisec = callPackage ../development/ocaml-modules/unisim_archisec { };
