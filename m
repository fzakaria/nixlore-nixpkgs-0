From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgcrypt: 1.1.10 -> 2.0.2
Date: Sat, 25 Jul 2026 16:12:37 +0000
Message-ID: <545659.patch.3949fdf8a3e0@nixpkgs.nixlore.dev>
In-Reply-To: <545659@nixpkgs.nixlore.dev>
References: <545659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545659/commits/3949fdf8a3e05d77a69920795671beb7d1977dfa
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgcrypt/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/im/imgcrypt/package.nix b/pkgs/by-name/im/imgcrypt/package.nix
index 890184f61c36..74dd378b3d15 100644
--- a/pkgs/by-name/im/imgcrypt/package.nix
+++ b/pkgs/by-name/im/imgcrypt/package.nix
@@ -6,24 +6,26 @@
 
 buildGoModule (finalAttrs: {
   pname = "imgcrypt";
-  version = "1.1.10";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "imgcrypt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-81jfoWHYYenGQFcQI9kk8uPnv6FcyOtcJjpo1ykdtOI=";
+    hash = "sha256-xHL+vxjGkjkDCEHMVOQsT6uokZq50iFAqGyDj6dDuG4=";
   };
 
-  vendorHash = null;
+  modRoot = "cmd";
+
+  vendorHash = "sha256-tTRYEvqhQm1XpSvXDDXEx5piZYOxAtmcjf2dLL9fGck=";
 
   ldflags = [
     "-X github.com/containerd/containerd/version.Version=${finalAttrs.version}"
   ];
 
   subPackages = [
-    "cmd/ctd-decoder"
-    "cmd/ctr"
+    "ctd-decoder"
+    "ctr"
   ];
 
   postFixup = ''
