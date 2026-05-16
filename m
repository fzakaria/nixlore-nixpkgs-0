From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bspwm: fix hash, set strictDeps, structuredAttrs
Date: Sat, 16 May 2026 08:32:15 +0000
Message-ID: <520758.patch.880753cad36b@nixpkgs.nixlore.dev>
In-Reply-To: <520758@nixpkgs.nixlore.dev>
References: <520758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520758/commits/880753cad36bf35c67a176d32c214aed68af20ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bs/bspwm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bspwm/package.nix b/pkgs/by-name/bs/bspwm/package.nix
index 047de693024f..842027ff9b04 100644
--- a/pkgs/by-name/bs/bspwm/package.nix
+++ b/pkgs/by-name/bs/bspwm/package.nix
@@ -14,11 +14,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "bspwm";
   version = "0.9.12";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "baskerville";
     repo = "bspwm";
     tag = finalAttrs.version;
-    sha256 = "sha256-sEheWAZgKVDCEipQTtDLNfDSA2oho9zU9gK2d6W6WSU=";
+    hash = "sha256-sEheWAZgKVDCEipQTtDLNfDSA2oho9zU9gK2d6W6WSU=";
   };
 
   buildInputs = [
