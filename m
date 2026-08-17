From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Mon, 17 Aug 2026 18:47:33 +0000
Message-ID: <551916.r4953572907@nixpkgs.nixlore.dev>
In-Reply-To: <551916@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#pullrequestreview-4953572907
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a downstream consumer of this derivation in [`nixpkgs-xr#proton-rtsp-bin`](https://github.com/nix-community/nixpkgs-xr/blob/f94d1bb2af288ef9335647dd0b55dabb1dcae302/pkgs/by-name/pr/proton-rtsp-bin/package.nix) I'd prefer this to be easier to override. Maybe it would even be time for a `buildSteamCompatTool` or something like that?

I have the following diff that would just keep the tool name next to src so that it can be overridden by downstream derivations:
```patch
diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index c44056876e67..7385c1bc746c 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-ge-bin";
   version = "GE-Proton11-5";
 
-  src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
+  inherit (finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}) src toolName;
 
   dontUnpack = true;
   dontConfigure = true;
@@ -37,15 +37,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  preFixup =
-    lib.optionalString stdenvNoCC.hostPlatform.isx86_64 ''
-      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-        --replace-fail "${finalAttrs.version}-x86_64" "${steamDisplayName}"
-    ''
-    + lib.optionalString stdenvNoCC.hostPlatform.isAarch64 ''
-      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-        --replace-fail "${finalAttrs.version}-aarch64" "${steamDisplayName}"
-    '';
+  preFixup = ''
+    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+      --replace-fail "$toolName" "${steamDisplayName}"
+  '';
 
   /*
     We use the created releases, and not the tags, for the update script as nix-update loads releases.atom
@@ -56,14 +51,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     See: <https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650>
   */
   passthru = {
-    sources = {
-      "x86_64-linux" = fetchzip {
-        url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-Sbyi5zXMhPIKSotvL5LEZ2dbDoLpXRcCyuY9TsnBnus=";
+    variants = {
+      "x86_64-linux" = {
+        toolName = "${finalAttrs.version}-x86_64";
+        src = fetchzip {
+          url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
+          hash = "sha256-Sbyi5zXMhPIKSotvL5LEZ2dbDoLpXRcCyuY9TsnBnus=";
+        };
       };
-      "aarch64-linux" = fetchzip {
-        url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-fS4N2ip8IvhMfrJsfHnrq+zA/41qJd6kbLQ0+5lZ5uE=";
+      "aarch64-linux" = {
+        toolName = "${finalAttrs.version}-aarch64";
+        src = fetchzip {
+          url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
+          hash = "sha256-fS4N2ip8IvhMfrJsfHnrq+zA/41qJd6kbLQ0+5lZ5uE=";
+        };
       };
     };
 
@@ -73,7 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       repo="https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases"
       version="$(curl -sL "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output)"
       for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version proton-ge-bin "$version" --ignore-same-version --source-key="sources.$platform"
+        update-source-version proton-ge-bin "$version" --ignore-same-version --source-key="variants.$platform.src"
       done
     '';
   };
```
