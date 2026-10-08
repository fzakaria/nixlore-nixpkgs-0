From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] mailutils: disable tests on linux
Date: Thu, 08 Oct 2026 18:10:26 +0000
Message-ID: <571813.patch.3b2597f7101f@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/3b2597f7101f8abe48ad5369c68b66a6791bab52
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're requiring lots of manual restarts persistently,
and there's even no .meta.maintainers who could do something about it.
I'm leaving them on darwin, so that I don't revert the recent PR #548624
---
 pkgs/by-name/ma/mailutils/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 420b72b5ff02..225a5ec475ae 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -123,7 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkpasswd
   ];
 
-  doCheck = true;
+  # On Hydra the *-linux tests are very flaky.  Maybe they're sensitive to load.
+  doCheck = stdenv.hostPlatform.isDarwin;
 
   meta = {
     description = "Rich and powerful protocol-independent mail framework";
