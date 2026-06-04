From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] goredo: limit checkPhase in cross builds
Date: Thu, 04 Jun 2026 09:30:13 +0000
Message-ID: <527897.patch.2465193d030c@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897/commits/2465193d030cb6e9c9b026cb8cbb248657f18c0b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goredo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index 772a8f71b443..0665f043cede 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
     cd ..
   '';
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     rm t/apenwarr-105-sympath.t
   '';
