From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: 5.0.0 -> 5.1.1
Date: Tue, 22 Jul 2025 14:39:23 +0000
Message-ID: <427457.rc2222770275@nixpkgs.nixlore.dev>
In-Reply-To: <427457.rc2222663298@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev> <427457.rc2222663298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457#discussion_r2222770275
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -30,7 +30,7 @@ python3Packages.buildPythonApplication {
>      owner = "tractor";
>      repo = "tractor";
>      tag = version;
> -    hash = "sha256-KyVL3dFofoi2TRtZo557X9P/RD16v94VuWdtdAskZk4=";
> +    hash = "sha256-pyGDxHOpaZutUhXRwGAN77fGNn68EWIGgWu80avkuSI=";
>    };
>  
>    patches = [ ./fix-gsettings-schema.patch ];

If I remove this patch I get
```
Traceback (most recent call last):
  File "/nix/store/whdq5pw54gvwdmlqxf697p6f97a48fz0-carburetor-5.1.1/share/carburetor/carburetor/carburetor.py", line 34, in do_startup
    actions.do_startup(self)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/whdq5pw54gvwdmlqxf697p6f97a48fz0-carburetor-5.1.1/share/carburetor/carburetor/actions.py", line 58, in do_startup
    "set-proxy", None, GLib.Variant.new_boolean(db.get_val("auto-set"))
                                                ~~~~~~~~~~^^^^^^^^^^^^
  File "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-packages/tractor/db.py", line 43, in get_val
    conf = dconf()
  File "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-packages
    raise FileNotFoundError(
    ...<7 lines>...
    )
FileNotFoundError: 
        Please compile the "tractor.gschema.xml" file.
        In GNU/Linux you can copy it from
        "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-package
s/tractor"
        to "/nix/store/dhad7psywld7fav6r6bk94m1sywi0148-gsettings-desktop-schemas-48.0/share/g
settings-schemas/gsettings-desktop-schemas-48.0/glib-2.0/schemas" and run:
        "sudo glib-compile-schemas /nix/store/dhad7psywld7fav6r6bk94m1sywi0148-gsettings-deskt
op-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0/glib-2.0/schemas"
        
Traceback (most recent call last):
  File "/nix/store/whdq5pw54gvwdmlqxf697p6f97a48fz0-carburetor-5.1.1/share/carburetor/carburet
or/actions.py", line 113, in on_connect
    if stop_on_no_executable() or stop_on_no_bridges():
       ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/whdq5pw54gvwdmlqxf697p6f97a48fz0-carburetor-5.1.1/share/carburetor/carburet
or/actions.py", line 299, in stop_on_no_executable
    bridge_type = db.get_val("bridge-type")
  File "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-packages
/tractor/db.py", line 43, in get_val
    conf = dconf()
  File "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-packages
/tractor/db.py", line 25, in dconf
    raise FileNotFoundError(
    ...<7 lines>...
    )
FileNotFoundError: 
        Please compile the "tractor.gschema.xml" file.
        In GNU/Linux you can copy it from
        "/nix/store/ffbbmd2y2vby7pr1xch6rhl8qll91vbg-tractor-5.1.0/lib/python3.13/site-packages/tractor"
        to "/nix/store/dhad7psywld7fav6r6bk94m1sywi0148-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0/glib-2.0/schemas" and run:
        "sudo glib-compile-schemas /nix/store/dhad7psywld7fav6r6bk94m1sywi0148-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0/glib-2.0/schemas"
 ```
