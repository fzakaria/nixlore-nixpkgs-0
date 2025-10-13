From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Mon, 13 Oct 2025 15:19:05 +0000
Message-ID: <443247.r3332037151@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#pullrequestreview-3332037151
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Summary off recommended changes:
```diff
diff --git a/package.nix b/package.nix
index ec85f42..6f195ef 100644
--- a/package.nix
+++ b/package.nix
@@ -90,11 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace scripts/create_bundle.sh \
       --replace-fail target/mac/ $out/Applications/ \
-      --replace-fail /bin/echo ${coreutils}/bin/echo \
-      --replace-fail "target/aarch64-apple-darwin/release/espanso target/x86_64-apple-darwin/release/espanso" "${placeholder "out"}/bin/espanso"
-    patchShebangs scripts/create_bundle.sh
-    substituteInPlace espanso/src/res/macos/Info.plist \
-      --replace-fail "<string>espanso</string>" "<string>${placeholder "out"}/Applications/Espanso.app/Contents/MacOS/espanso</string>"
+      --replace-fail /bin/echo ${coreutils}/bin/echo
     substituteInPlace espanso/src/path/macos.rs  espanso/src/path/linux.rs \
       --replace-fail '"/usr/local/bin/espanso"' '"${placeholder "out"}/bin/espanso"'
   '';
@@ -105,7 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall =
     if stdenv.hostPlatform.isDarwin then
       ''
-        ${stdenv.shell} ./scripts/create_bundle.sh
+        ${stdenv.shell} ./scripts/create_bundle.sh $out/bin/espanso
       ''
     else
       ''
```
