From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar64: 1.32.265 -> 1.32.266
Date: Fri, 05 Dec 2025 12:59:01 +0000
Message-ID: <468090.patch.9dab6bd39bf1@nixpkgs.nixlore.dev>
In-Reply-To: <468090@nixpkgs.nixlore.dev>
References: <468090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468090/commits/9dab6bd39bf17f5bf6da142c36ef9df0b10eff7a
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar64/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/os/oscar64/package.nix b/pkgs/by-name/os/oscar64/package.nix
index 15eea238d2da..32ac834579a4 100644
--- a/pkgs/by-name/os/oscar64/package.nix
+++ b/pkgs/by-name/os/oscar64/package.nix
@@ -3,27 +3,18 @@
   stdenv,
   nix-update-script,
   fetchFromGitHub,
-  fetchpatch2,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oscar64";
-  version = "1.32.265";
+  version = "1.32.266";
 
   src = fetchFromGitHub {
     owner = "drmortalwombat";
     repo = "oscar64";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nPwebydRFHoIWp2sbfPaudKj/sPZRKamYdIuSVZ9dcc=";
+    hash = "sha256-udbVRdGIGv3jgeh1cKp7MhSDxNs56FlqEbpzgfWcieE=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "fix-make-install.patch";
-      url = "https://github.com/drmortalwombat/oscar64/commit/af9e06a467be07422bc87058bebdef79e0a94ea1.patch?full_index=1";
-      hash = "sha256-YsbdYi+dwLQSGOT8krJsFqJxS0EpIiQqavQpH0nl7S0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace ./oscar64.1 \
       --replace-fail "/usr/local/bin/oscar64" "$out/bin/oscar64" \
