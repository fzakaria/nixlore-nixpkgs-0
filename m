From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix 3D acceleration
Date: Wed, 30 Jul 2025 05:39:02 +0000
Message-ID: <428689.rc2241579873@nixpkgs.nixlore.dev>
In-Reply-To: <428689.patch.598d1fd50035@nixpkgs.nixlore.dev>
References: <428689@nixpkgs.nixlore.dev> <428689.patch.598d1fd50035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428689#discussion_r2241579873
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -213,6 +212,12 @@ stdenv.mkDerivation (finalAttrs: {
>      grep 'libasound\.so\.2'     src include -rI --files-with-match | xargs sed -i -e '
>        s@"libasound\.so\.2"@"${alsa-lib.out}/lib/libasound.so.2"@g'
>  
> +    substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
> +      --replace-fail \"libGL.so.1\" \"${libGL.out}/lib/libGL.so.1\"
> +
> +    substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp \
> +      --replace-fail \"VBoxDxVk\" \"$out/libexec/virtualbox/VBoxDxVk.so\"

If I understand correctly, this second `substituteInPlace` works in conjuction with the patch provided below. If so, can you pleasse add a comment?

```suggestion
    substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp \
      --replace-fail \"VBoxDxVk\" \"$out/libexec/virtualbox/VBoxDxVk.so\"
```
