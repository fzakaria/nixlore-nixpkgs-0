From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tests.config: extend the existing `config`
Date: Thu, 19 Feb 2026 16:10:31 +0000
Message-ID: <492152.patch.368b0d3689c0@nixpkgs.nixlore.dev>
In-Reply-To: <492152@nixpkgs.nixlore.dev>
References: <492152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492152/commits/368b0d3689c0459e8966293ff69605f00e0a5612
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/config.nix b/pkgs/test/config.nix
index 0f24130efc65..41f4449a808c 100644
--- a/pkgs/test/config.nix
+++ b/pkgs/test/config.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   pkgs,
   ...
 }:
@@ -17,7 +18,7 @@ lib.recurseIntoAttrs {
     let
       pkgs' = import ../.. {
         system = pkgs.stdenv.hostPlatform.system;
-        config = {
+        config = config // {
           permittedInsecurePackages = builtins.seq pkgs'.glibc.version [ ];
         };
       };
