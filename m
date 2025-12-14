From: "Alan Clucas" <alan@clucas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-workflows: 3.6.10 -> 3.7.6
Date: Sun, 14 Dec 2025 18:02:49 +0000
Message-ID: <470803.patch.67778d9f92d0@nixpkgs.nixlore.dev>
In-Reply-To: <470803@nixpkgs.nixlore.dev>
References: <470803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470803/commits/67778d9f92d077b564b090aaba31e4c130053c37
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index ccec9fd24637..ac6b4fc86911 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -9,19 +9,25 @@
 
 buildGoModule rec {
   pname = "argo-workflows";
-  version = "3.6.10";
+  version = "3.7.6";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo";
     tag = "v${version}";
-    hash = "sha256-TM/eK8biMxKV4SFJ1Lys+NPPeaHVjbBo83k2RH1Xi40=";
+    hash = "sha256-CeSXWtbwXnxATeLpiKdnxxWJhbMYkpAwjOAWq3ct+LQ=";
   };
 
-  vendorHash = "sha256-Y/2+ykzcJdA5uwP1v9Z1wZtF3hBV2x7XZc7+FhPJP64=";
+  vendorHash = "sha256-ePEAtQ3VnuhEoWgTSC3dMzu7/+fAAgDtnPRPvU2tAF0=";
 
   doCheck = false;
 
+  preBuild = ''
+    # Create placeholder file for UI's go:embed directive
+    mkdir -p ui/dist/app
+    touch ui/dist/app/index.html
+  '';
+
   subPackages = [
     "cmd/argo"
   ];
