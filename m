From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 22 Jun 2026 20:37:27 +0000
Message-ID: <533961.rc3455287314@nixpkgs.nixlore.dev>
In-Reply-To: <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3455287314
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
> @@ -60,21 +62,30 @@ stdenv.mkDerivation rec {
> [...]
> +  qtWrapperArgs = [
> +    "--add-flags"
> +    "--common-elements-dir=${placeholder "out"}/share/qelectrotech/elements"
> +    "--add-flags"
> +    "--common-tbt-dir=${placeholder "out"}/share/qelectrotech/titleblocks"
> +    "--add-flags"
> +    "--lang-dir=${placeholder "out"}/share/qelectrotech/lang"
> +  ];

alternative fix:
```diff
--- a/pkgs/by-name/qe/qelectrotech/package.nix
+++ b/pkgs/by-name/qe/qelectrotech/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace cmake/fetch_kdeaddons.cmake \
       --replace-fail "DEFINED BUILD_WITH_KF5" "BUILD_WITH_KF5"
+    substituteInPlace cmake/paths_compilation_installation.cmake \
+      --replace-fail 'set(INSTALL_PREFIX              "/usr/local/")' 'set(INSTALL_PREFIX              "${placeholder "out"}/")'
   '';
 
   cmakeFlags = [
```

this results in:
```
Paths used for compilation and installation of QET
--------------------------------------------------
COMPIL_PREFIX              /usr/local/
INSTALL_PREFIX             /nix/store/9qm9yp8k32p9nagakf4780100slfs370-qelectrotech-0.100/
QET_BINARY_PATH            bin/
QET_COMMON_COLLECTION_PATH /nix/store/9qm9yp8k32p9nagakf4780100slfs370-qelectrotech-0.100/share/qelectrotech/elements/
QET_COMMON_TBT_PATH        /nix/store/9qm9yp8k32p9nagakf4780100slfs370-qelectrotech-0.100/share/qelectrotech/titleblocks/
QET_LANG_PATH              /nix/store/9qm9yp8k32p9nagakf4780100slfs370-qelectrotech-0.100/share/qelectrotech/lang/
QET_EXAMPLES_PATH          /nix/store/9qm9yp8k32p9nagakf4780100slfs370-qelectrotech-0.100/share/qelectrotech/examples/
QET_LICENSE_PATH           doc/qelectrotech/
QET_MIME_PACKAGE_PATH      ../share/mime/packages/
QET_DESKTOP_PATH           share/applications/
QET_ICONS_PATH             share/icons/hicolor/
QET_MAN_PATH               man/
QET_APPDATA_PATH           share/appdata
```

whereas the qtwrapper results in adding this to the wrapping starter script:
```
   17      --add-flags '--common-elements-dir=/nix/store/7rjiwz9hnjfzpcfar8c6ycqvnsfj5h4w-qelectrotech-0.100/share/qelectrotech/elements' \                                                                      
   18      --add-flags '--common-tbt-dir=/nix/store/7rjiwz9hnjfzpcfar8c6ycqvnsfj5h4w-qelectrotech-0.100/share/qelectrotech/titleblocks' \                                                                        
   19      --add-flags '--lang-dir=/nix/store/7rjiwz9hnjfzpcfar8c6ycqvnsfj5h4w-qelectrotech-0.100/share/qelectrotech/lang' \           
```
while INSTALL_PREFIX stays with /usr/local.

I honestly don't know what's the better approach. Both works for me. I'm totally fine with qtwrapper version.
