From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nvibrant: modernize
Date: Thu, 12 Mar 2026 13:20:30 +0000
Message-ID: <499258.patch.78280c831033@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/78280c831033a7117f0d1d245d876466930c9bb0
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvibrant/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index afabbff94736..6432f2647dc0 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Tremeschin";
     repo = "nvibrant";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RZIi1V3hcwZdaI84Nd0YSQOjDng9/ZDg7aqfTL7GJIU=";
     fetchSubmodules = true;
   };
@@ -27,11 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
-  meta = with lib; {
+  meta = {
     description = "Configure NVIDIA's Digital Vibrance on Wayland";
     homepage = "https://github.com/Tremeschin/nvibrant";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.mikaeladev ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mikaeladev ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "nvibrant";
   };
