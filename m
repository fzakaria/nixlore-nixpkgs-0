From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: 0.13.4 -> 0.13.5
Date: Sat, 28 Nov 2026 02:47:23 +0000
Message-ID: <594433.patch.2c7f202b77dd@nixpkgs.nixlore.dev>
In-Reply-To: <594433@nixpkgs.nixlore.dev>
References: <594433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594433/commits/2c7f202b77dde1c7407e1cc20a44a89cc838936e
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index a1038b007ea2..6369abe51c0c 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -13,22 +13,17 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "entire";
-  version = "0.13.4";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "entireio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nakjm46p/OF1oixgVSvrj/XRxy9Mtj9lNtzQSzkEHNY=";
+    hash = "sha256-eN8XTD0uw+TVtSCKhsQKPF7WeFErgFwhazMVh65pWiA=";
   };
 
   vendorHash = "sha256-/0dek0VPV2GOC8uGrFXJPFSm+T5eWNr91WaVZOQHl+U=";
 
-  postPatch = ''
-    # Remove when Go in Nixpkgs is updated to 1.27.4.
-    substituteInPlace go.mod --replace-fail 'go 1.27.4' 'go 1.27.3'
-  '';
-
   subPackages = [
     "cmd/entire"
     "cmd/git-remote-entire"
