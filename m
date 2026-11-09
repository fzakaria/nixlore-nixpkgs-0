From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: add official ros3Support nix argument
Date: Mon, 09 Nov 2026 15:34:52 +0000
Message-ID: <584996.rc4514553954@nixpkgs.nixlore.dev>
In-Reply-To: <584996.rc4506971942@nixpkgs.nixlore.dev>
References: <584996@nixpkgs.nixlore.dev> <584996.rc4506971942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584996#discussion_r4514553954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2387,13 +2387,9 @@ let
>  
>      Rhdf5lib =
>        let
> -        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
> -          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
> -          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
> -          postInstall = (attrs.postInstall or "") + ''
> -            cp src/libhdf5.settings $dev/lib

I applied the following diff on branch `master`:

```diff
diff --git i/pkgs/development/r-modules/default.nix w/pkgs/development/r-modules/default.nix
index 10c85df3c1ab..316814c54cc3 100644
--- i/pkgs/development/r-modules/default.nix
+++ w/pkgs/development/r-modules/default.nix
@@ -2387,13 +2387,9 @@ let
 
     Rhdf5lib =
       let
-        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
-          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
-          postInstall = (attrs.postInstall or "") + ''
-            cp src/libhdf5.settings $dev/lib
-          '';
-        });
+        hdf5 = pkgs.hdf5_2.override {
+          ros3Support = true;
+        };
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
         propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
```

And this command:

```sh
tree $(nix build --print-out-paths --no-link -Lf. rPackages.Rhdf5lib.passthru.hdf5.dev) | grep settings
```

Prints nothing. OTOH this command is OK:

```sh
nix shell --impure --expr '
  with import '$PWD' {};
  rWrapper.override {
    packages = with rPackages; [
      Rhdf5lib
    ];
  }
' --command R --quiet -e 'packageVersion("Rhdf5lib")'
```

Prints:

```
> packageVersion("Rhdf5lib")
[1] ‘2.0.0’
```
