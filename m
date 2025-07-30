From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix 3D acceleration
Date: Wed, 30 Jul 2025 05:41:12 +0000
Message-ID: <428689.rc2241582456@nixpkgs.nixlore.dev>
In-Reply-To: <428689.rc2233867425@nixpkgs.nixlore.dev>
References: <428689@nixpkgs.nixlore.dev> <428689.rc2233867425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428689#discussion_r2241582456
X-GitHub-Login: rolfschr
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

I was not able to reproduce any vulkan-problems after I removed the patching here. I did not dare to remove it in my PR because I was unsure whether it is necessary in other scenarios (example: non-NixOS). I'm happy it is removed though.
