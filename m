From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic, xonotic-data: move to by-name
Date: Fri, 06 Nov 2026 12:56:01 +0000
Message-ID: <581698.rc4492625719@nixpkgs.nixlore.dev>
In-Reply-To: <581698.rc4492553978@nixpkgs.nixlore.dev>
References: <581698@nixpkgs.nixlore.dev> <581698.rc4492553978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581698#discussion_r4492625719
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonotic-data/package.nix b/pkgs/by-name/xo/xonotic-data/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  fetchzip,
> +  xonotic,
> +}:
> +
> +fetchzip {
> +  name = "xonotic-data";
> +  url = "https://dl.xonotic.org/xonotic-${xonotic.version}.zip";

Here's a patch for the non-passthru version:

```patch
diff --git a/pkgs/by-name/xo/xonotic-data/package.nix b/pkgs/by-name/xo/xonotic-data/package.nix
deleted file mode 100644
index ec76012c4fc7..000000000000
--- a/pkgs/by-name/xo/xonotic-data/package.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  fetchzip,
-  xonotic,
-}:
-
-fetchzip {
-  name = "xonotic-data";
-  url = "https://dl.xonotic.org/xonotic-${xonotic.version}.zip";
-  hash = "sha256-Lhjpyk7idmfQAVn4YUb7diGyyKZQBfwNXxk2zMOqiZQ=";
-  postFetch = ''
-    cd $out
-    rm -rf $(ls | grep -v "^data$" | grep -v "^key_0.d0pk$")
-  '';
-  meta.hydraPlatforms = [ ];
-  inherit (xonotic) version;
-  pname = "xonotic";
-}
diff --git a/pkgs/by-name/xo/xonotic/package.nix b/pkgs/by-name/xo/xonotic/package.nix
index 58921a3e8f96..07329261ebb8 100644
--- a/pkgs/by-name/xo/xonotic/package.nix
+++ b/pkgs/by-name/xo/xonotic/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchurl,
+  fetchzip,
   makeWrapper,
   runCommand,
   makeDesktopItem,
-  xonotic-data,
   copyDesktopItems,
   # required for both
   unzip,
@@ -219,6 +219,16 @@ runCommand "xonotic${variant}-${version}"
   {
     inherit xonotic-unwrapped version;
     pname = "${pname}${variant}";
+
+    data = fetchzip {
+      name = "xonotic-${version}-data";
+      url = "https://dl.xonotic.org/xonotic-${version}.zip";
+      hash = "sha256-Lhjpyk7idmfQAVn4YUb7diGyyKZQBfwNXxk2zMOqiZQ=";
+      postFetch = ''
+        cd $out
+        rm -rf $(ls | grep -v "^data$" | grep -v "^key_0.d0pk$")
+      '';
+    };
     nativeBuildInputs = [
       makeWrapper
       copyDesktopItems
@@ -251,7 +261,7 @@ runCommand "xonotic${variant}-${version}"
     ''
     + ''
       for binary in $out/bin/xonotic-*; do
-        wrapProgram $binary --add-flags "-basedir ${xonotic-data}" --prefix LD_LIBRARY_PATH : "${xonotic-unwrapped}/lib"
+        wrapProgram $binary --add-flags "-basedir $data" --prefix LD_LIBRARY_PATH : "${xonotic-unwrapped}/lib"
       done
     ''
   )
```
