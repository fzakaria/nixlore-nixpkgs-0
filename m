From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tabbyapi: 0-unstable-2026-09-28 -> 0-unstable-2026-10-11
Date: Mon, 12 Oct 2026 10:13:22 +0000
Message-ID: <573140.patch.fbdb82ce05b0@nixpkgs.nixlore.dev>
In-Reply-To: <573140@nixpkgs.nixlore.dev>
References: <573140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573140/commits/fbdb82ce05b0fc9d95ee4a29235fe5a8e7d113e5
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index 6fcdb67bc8cd..2bd867cd2b21 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-09-28";
+  version = "0-unstable-2026-10-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "be74bf0a00bcb3a518e6feb7606f150c189be637";
-    hash = "sha256-VnqD6nTgMx++zSjsLr5hpMH2jdGkreugXPcjQMQF6Mg=";
+    rev = "2636ef602b55b5343cf3740dd55a77f21e0a8003";
+    hash = "sha256-oQnM8aYLbqwdjJOQ2l3R8iyrv5tCZrMNRjy6rwQYQTI=";
   };
 
   build-system = with python3Packages; [
@@ -87,7 +87,7 @@ python3Packages.buildPythonApplication {
   '';
 
   passthru = {
-    cudaSupport = python3Packages.torch.cudaSupport;
+    inherit (python3Packages.torch) cudaSupport rocmSupport;
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
