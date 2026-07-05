From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: fix wayland clipboard access
Date: Sun, 05 Jul 2026 23:06:15 +0000
Message-ID: <538755.c4887906422@nixpkgs.nixlore.dev>
In-Reply-To: <538755@nixpkgs.nixlore.dev>
References: <538755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538755#issuecomment-4887906422
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamesward , this change is incompatible with your other PR https://github.com/NixOS/nixpkgs/pull/532447:

I was able to combine the two with the following change:

```diff
diff --git a/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh b/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
index 7afe4a179e92..d6e11859bf40 100644
--- a/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
+++ b/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
@@ -26,4 +26,8 @@ if [ -n "$dataDir" ]; then
     @coreutils@/bin/install -m 0644 "@share@/tui.js.sha256" "$dataDir/tui.js.sha256"
 fi
 
+if [ -n "@wlclipboard@" ]; then
+    export PATH="$PATH:@wlclipboard@"
+fi
+
 exec "@libexec@" "$@"
diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
index 99b1080c4da1..3eb8e7ae4e90 100644
--- a/pkgs/by-name/ki/kiro-cli/package.nix
+++ b/pkgs/by-name/ki/kiro-cli/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  makeWrapper,
   undmg,
   versionCheckHook,
   xz,
@@ -57,9 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       autoPatchelfHook
       python3
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux && waylandSupport) [
-      makeWrapper
-    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       undmg
     ];
@@ -84,12 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 bin/kiro-cli-chat $out/libexec/kiro-cli/kiro-cli-chat
     install -Dm755 bin/kiro-cli-term $out/libexec/kiro-cli/kiro-cli-term
   ''
-  + lib.optionalString (stdenv.hostPlatform.isLinux && waylandSupport) ''
-    for bin in kiro-cli kiro-cli-chat kiro-cli-term; do
-      wrapProgram $out/bin/$bin \
-        --suffix PATH : ${lib.makeBinPath [ wl-clipboard ]}
-    done
-  ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin $out/Applications
     cp -r "../Kiro CLI.app" "$out/Applications/"
@@ -177,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
         --subst-var-by coreutils ${coreutils} \
         --subst-var-by bun ${lib.getExe bun} \
         --subst-var-by share $out/share/kiro-cli \
+        --subst-var-by wlclipboard ${lib.optionalString waylandSupport (lib.makeBinPath [ wl-clipboard ])} \
         --subst-var-by libexec $out/libexec/kiro-cli/$binname
       chmod 0755 $out/bin/$binname
     done
```

Verified by using the `/copy` command within Kiro and pasting the message elsewhere.
