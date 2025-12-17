From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: fix flaky build
Date: Wed, 17 Dec 2025 22:48:10 +0000
Message-ID: <471830.patch.551be48ccd65@nixpkgs.nixlore.dev>
In-Reply-To: <471830@nixpkgs.nixlore.dev>
References: <471830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471830/commits/551be48ccd65d995b9ae377b35d328185613d411
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index e10dae63b11a..3d4b39368e76 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -72,6 +72,8 @@ buildNpmPackage' rec {
 
     # unneeded for desktop, and causes errors
     rm -r apps/cli
+
+    export CONCURRENTLY_MAX_PROCESSES=1
   '';
 
   nodejs = nodejs_22;
