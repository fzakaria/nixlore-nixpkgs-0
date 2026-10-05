From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-hub: add darwin support
Date: Mon, 05 Oct 2026 05:05:33 +0000
Message-ID: <566473.c5988455373@nixpkgs.nixlore.dev>
In-Reply-To: <566473@nixpkgs.nixlore.dev>
References: <566473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566473#issuecomment-5988455373
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to work

```
@@ -86,9 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       makeWrapper
+      rcodesign
       unzip
     ];

+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Without a provider configuration, electron-updater cannot fetch updates.
+    rm Contents/Resources/app-update.yml
+  '';
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     at-spi2-atk
@@ -153,6 +160,10 @@ stdenv.mkDerivation (finalAttrs: {

         mkdir -p $out/Applications/Antigravity.app
         cp -R . $out/Applications/Antigravity.app
+        # Ad-hoc signatures cannot satisfy hardened-runtime library validation.
+        find $out/Applications/Antigravity.app/Contents -name '*.app' -type d \
+          -exec rcodesign sign --code-signature-flags linker-signed {} \;
+        rcodesign sign --code-signature-flags linker-signed $out/Applications/Antigravity.app
         makeWrapper $out/Applications/Antigravity.app/Contents/MacOS/Antigravity $out/bin/antigravity

         runHook postInstall
```
