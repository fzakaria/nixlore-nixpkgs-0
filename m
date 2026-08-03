From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] versionCheckHook: enable `__structuredAttrs`
Date: Mon, 03 Aug 2026 07:57:13 +0000
Message-ID: <548713.patch.a2659c802750@nixpkgs.nixlore.dev>
In-Reply-To: <548713@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713/commits/a2659c802750377e3fe9d1cf9f31aaa2478aaf8a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versionCheckHook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/versionCheckHook/package.nix b/pkgs/by-name/ve/versionCheckHook/package.nix
index 6e5f3301f774..9836af765ba0 100644
--- a/pkgs/by-name/ve/versionCheckHook/package.nix
+++ b/pkgs/by-name/ve/versionCheckHook/package.nix
@@ -10,6 +10,7 @@ makeSetupHook {
     storeDir = builtins.storeDir;
     envCommand = lib.getExe' coreutils "env"; # Cannot call it env, because it isn't an attrset of environment variables!
   };
+  __structuredAttrs = true;
   meta = {
     description = "Lookup for $version in the output of --help and --version";
     maintainers = with lib.maintainers; [ doronbehar ];
