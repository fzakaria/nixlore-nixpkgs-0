From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nixpkgs.config: use mkDefault for _module.args.docPrefix
Date: Thu, 12 Feb 2026 19:13:04 +0000
Message-ID: <489889.patch.f18d5e393695@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889/commits/f18d5e393695e76bb01de9e5fa39a2a6ef6b2515
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 8c4438ae154d..a92dd200ccf6 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -9,7 +9,7 @@
 {
   config,
   lib,
-  docPrefix ? "",
+  docPrefix,
   ...
 }:
 
@@ -515,6 +515,7 @@ in
   inherit options;
 
   config = {
+    _module.args.docPrefix = lib.mkDefault "";
     warnings =
       optionals config.warnUndeclaredOptions (
         mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or { }
