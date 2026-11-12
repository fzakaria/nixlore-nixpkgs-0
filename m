From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jamesdsp-pulse: migrate to pkgs/by-name
Date: Thu, 12 Nov 2026 21:32:40 +0000
Message-ID: <587384.patch.6c59762b98e1@nixpkgs.nixlore.dev>
In-Reply-To: <587384@nixpkgs.nixlore.dev>
References: <587384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587384/commits/6c59762b98e10215daba5e17320249e5bef2a8ca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move jamesdsp-pulse from all-packages.nix to pkgs/by-name/ja/jamesdsp-pulse/package.nix
to simplify package layout and reduce merge conflicts in all-packages.nix.
---
 pkgs/by-name/ja/jamesdsp-pulse/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix            | 5 -----
 2 files changed, 8 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ja/jamesdsp-pulse/package.nix

diff --git a/pkgs/by-name/ja/jamesdsp-pulse/package.nix b/pkgs/by-name/ja/jamesdsp-pulse/package.nix
new file mode 100644
index 000000000000..57565e0f026a
--- /dev/null
+++ b/pkgs/by-name/ja/jamesdsp-pulse/package.nix
@@ -0,0 +1,8 @@
+{
+  jamesdsp,
+}:
+
+jamesdsp.override {
+  usePipewire = false;
+  usePulseaudio = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491cd43689c3..03bed6304d1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2107,11 +2107,6 @@ with pkgs;
     isl_0_27
     ;
 
-  jamesdsp-pulse = callPackage ../by-name/ja/jamesdsp/package.nix {
-    usePipewire = false;
-    usePulseaudio = true;
-  };
-
   jc = with python3Packages; toPythonApplication jc;
 
   jello = with python3Packages; toPythonApplication jello;
