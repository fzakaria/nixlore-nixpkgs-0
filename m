From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix 3D acceleration
Date: Sun, 27 Jul 2025 08:40:57 +0000
Message-ID: <428689.rc2233867425@nixpkgs.nixlore.dev>
In-Reply-To: <428689.patch.598d1fd50035@nixpkgs.nixlore.dev>
References: <428689@nixpkgs.nixlore.dev> <428689.patch.598d1fd50035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428689#discussion_r2233867425
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -394,8 +400,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
>      # the source code (see postPatch).
>      + optionalString (!headless && !enableHardening) ''
> -      wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
> -         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"

How is vulkan-loader introduced how? Or is it not needed?
