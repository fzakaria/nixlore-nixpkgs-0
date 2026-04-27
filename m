From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] writeTextFile: invoke checkPhase with runPhase instead of eval
Date: Mon, 27 Apr 2026 15:43:33 +0000
Message-ID: <514080.patch.6820db2806d3@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/6820db2806d3cc7e2ac9f4a399030468503657b9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index a6b709287878..3d94c3f248ea 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -160,7 +160,7 @@ rec {
 
         buildCommand = ''
           runPhase installPhase
-          eval "$checkPhase"
+          runPhase checkPhase
         '';
 
         meta =
