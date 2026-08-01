From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 01 Aug 2026 18:16:44 +0000
Message-ID: <541813.c5152749951@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5152749951
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see what the issue is. That's annoying. The issue is that it unconditionally always adds all nativeBuildInputs to the `goModule` FOD. And yes you are correct, once the hash (+name) are set and a FOD is built once, it will never build again.

https://github.com/NixOS/nixpkgs/blob/2f87ae01e829895aa90254d07eb4a5ab431fe8f7/pkgs/build-support/go/module.nix#L96
I'm going to open an issue about that since it is pretty unexpected and breaks how setupHooks are expected to work.

Luckily there is a fix, it's just a bit dumb:

```patch
diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
index c0d13f582d..35c696d55e 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
@@ -27,19 +30,26 @@
       __structuredAttrs = true;
 
       nativeBuildInputs = [
-        zip
+        navidromePluginInstallHook
       ];
 
       ldflags = [ "-buildmode=c-shared" ];
 
+      overrideModAttrs = {
+        nativeBuildInputs = [
+          go
+          gitMinimal
+          cacert
+        ];
+      };
+
+      inherit bundleName;
       # Go plugins are built using go install which lands in $GOPATH/bin without
       # .wasm extension
       preInstall = ''
         find "$GOPATH"/bin/ -type f -exec cp \{\} "./plugin.wasm" \;
       '';
 
-      installPhase = builtins.readFile ./hooks/install-phase.sh;
-
       passthru = {
         isNavidromePlugin = true;
       }
```
reset the nativeBuildInputs with `overrideModAttrs`. 

A way to test if the FOD breaks is running `nom build -f. pkgsCross.wasi32.navidromePlugins.apple-music.goModules --rebuild`(or `nix build ...`)
