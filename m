From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] q: migrate to by-name
Date: Fri, 25 Jul 2025 15:00:27 +0000
Message-ID: <428368.patch.41b745e11579@nixpkgs.nixlore.dev>
In-Reply-To: <428368@nixpkgs.nixlore.dev>
References: <428368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428368/commits/41b745e11579ddcf4b8ee959673048401c5bbc59
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q/q/package.nix        | 35 +++++++++++++++++++++++++++++
 pkgs/tools/networking/q/default.nix | 35 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/q/q/package.nix
 delete mode 100644 pkgs/tools/networking/q/default.nix

diff --git a/pkgs/by-name/q/q/package.nix b/pkgs/by-name/q/q/package.nix
new file mode 100644
index 000000000000..89b76fcf2618
--- /dev/null
+++ b/pkgs/by-name/q/q/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "q";
+  version = "0.19.5";
+
+  src = fetchFromGitHub {
+    owner = "natesales";
+    repo = "q";
+    rev = "v${version}";
+    sha256 = "sha256-Chvh+L1RV/T/blFjGS2wiJynXxbWE6eKbu4TRTFTb3o=";
+  };
+
+  vendorHash = "sha256-7OknLdkJB3ujX/DL+DVdWFK5RcoEw5R9h/KY4OfKeCw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  doCheck = false; # tries to resolve DNS
+
+  meta = {
+    description = "Tiny and feature-rich command line DNS client with support for UDP, TCP, DoT, DoH, DoQ, and ODoH";
+    homepage = "https://github.com/natesales/q";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.das_j ];
+    mainProgram = "q";
+  };
+}
diff --git a/pkgs/tools/networking/q/default.nix b/pkgs/tools/networking/q/default.nix
deleted file mode 100644
index 89b76fcf2618..000000000000
--- a/pkgs/tools/networking/q/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "q";
-  version = "0.19.5";
-
-  src = fetchFromGitHub {
-    owner = "natesales";
-    repo = "q";
-    rev = "v${version}";
-    sha256 = "sha256-Chvh+L1RV/T/blFjGS2wiJynXxbWE6eKbu4TRTFTb3o=";
-  };
-
-  vendorHash = "sha256-7OknLdkJB3ujX/DL+DVdWFK5RcoEw5R9h/KY4OfKeCw=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  doCheck = false; # tries to resolve DNS
-
-  meta = {
-    description = "Tiny and feature-rich command line DNS client with support for UDP, TCP, DoT, DoH, DoQ, and ODoH";
-    homepage = "https://github.com/natesales/q";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.das_j ];
-    mainProgram = "q";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0563255a989d..5e7559fcda30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1129,8 +1129,6 @@ with pkgs;
 
   py7zr = with python3Packages; toPythonApplication py7zr;
 
-  q = callPackage ../tools/networking/q { };
-
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
 
   ronin = callPackage ../tools/security/ronin { };
