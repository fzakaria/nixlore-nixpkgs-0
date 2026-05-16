From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dblab: enable tests
Date: Sat, 16 May 2026 04:03:11 +0000
Message-ID: <520716.patch.97ce11ac524c@nixpkgs.nixlore.dev>
In-Reply-To: <520716@nixpkgs.nixlore.dev>
References: <520716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520716/commits/97ce11ac524c3ae09a64f19c337a259f99b9a25a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index b10a9e1df54c..7cd6cef44f0e 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -22,8 +22,8 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  # some tests require network access
-  doCheck = false;
+  doCheck = true;
+  checkFlags = [ "-short" ]; # Skip Docker-based integration tests
 
   meta = {
     description = "Database client every command line junkie deserves";
