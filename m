From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: set as default for zulu
Date: Wed, 17 Jun 2026 15:08:19 +0000
Message-ID: <443523.c4732036959@nixpkgs.nixlore.dev>
In-Reply-To: <443523@nixpkgs.nixlore.dev>
References: <443523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443523#issuecomment-4732036959
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sweethome3d, please add this change:

```diff
diff --git a/pkgs/applications/misc/sweethome3d/darwin.nix b/pkgs/applications/misc/sweethome3d/darwin.nix
index 0c5571895b69..de1784c7475e 100644
--- a/pkgs/applications/misc/sweethome3d/darwin.nix
+++ b/pkgs/applications/misc/sweethome3d/darwin.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild

-    ant macosxBundle -DjavaHome_macosx_arm64=${zulu.home}/zulu-${lib.versions.major zulu.version}.jdk/Contents/Home
+    ant macosxBundle -DjavaHome_macosx_arm64=${zulu.home}/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major zulu.version}.jdk/Contents/Home

     runHook postBuild
   '';
```
