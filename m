From: "salivala" <argosnothing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-recorder 0.5.0 -> 0.6.0
Date: Fri, 21 Nov 2025 16:19:30 +0000
Message-ID: <463797.patch.17f9b149b21c@nixpkgs.nixlore.dev>
In-Reply-To: <463797@nixpkgs.nixlore.dev>
References: <463797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463797/commits/17f9b149b21cc4330ab43a1db765930a73514468
X-GitHub-Login: argosnothing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-recorder/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wf/wf-recorder/package.nix b/pkgs/by-name/wf/wf-recorder/package.nix
index 94957e0b341b..365b905c1b50 100644
--- a/pkgs/by-name/wf/wf-recorder/package.nix
+++ b/pkgs/by-name/wf/wf-recorder/package.nix
@@ -14,28 +14,19 @@
   libpulseaudio,
   pipewire,
   libgbm,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
   pname = "wf-recorder";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ammen99";
     repo = "wf-recorder";
     rev = "v${version}";
-    hash = "sha256-7/fQOkfAw5v3irD5blJOdq88j0VBrPVQQufdt9wsACk=";
+    hash = "sha256-CY0pci2LNeQiojyeES5323tN3cYfS3m4pECK85fpn5I=";
   };
 
-  patches = [
-    # compile fixes from upstream, remove when they stop applying
-    (fetchpatch {
-      url = "https://github.com/ammen99/wf-recorder/commit/560bb92d3ddaeb31d7af77d22d01b0050b45bebe.diff";
-      sha256 = "sha256-7jbX5k8dh4dWfolMkZXiERuM72zVrkarsamXnd+1YoI=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
