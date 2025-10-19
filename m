From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sun, 19 Oct 2025 20:54:40 +0000
Message-ID: <451068.c3419950281@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3419950281
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex @ppom0 could I have your thoughts on the following:

```diff
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index fb9798e26151..db08245d6774 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -13,6 +13,8 @@
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
+  nix-update-script,
+  _experimental-update-script-combinators,
 }:
 buildNpmPackage (final: {
   pname = "winboat";
@@ -44,7 +46,16 @@ buildNpmPackage (final: {
   makeCacheWritable = true;
 
   guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };
-  passthru.guest-server = final.guest-server;
+  passthru = {
+    guest-server = final.guest-server;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      (nix-update-script {
+        attrPath = "winboat.guest-server";
+        extraArgs = [ "--version=skip" ];
+      })
+    ];
+  };
 
   buildPhase = ''
     node scripts/build.ts
```

I've tested that it works as intended but I'd like some feedback before I proceed with its inclusion
