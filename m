From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix Vulkan loader lookup in VBoxDxVk
Date: Tue, 27 Oct 2026 13:33:02 +0000
Message-ID: <579100.rc4389284155@nixpkgs.nixlore.dev>
In-Reply-To: <579100.patch.57c7e1e074c3@nixpkgs.nixlore.dev>
References: <579100@nixpkgs.nixlore.dev> <579100.patch.57c7e1e074c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579100#discussion_r4389284155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -399,6 +400,14 @@ stdenv.mkDerivation (finalAttrs: {
>        wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
>      '';
>  
> +  postFixup = ''
> +    # VBoxDxVk loads Vulkan dynamically; add its path after RPATH shrinking.
> +    if [ -e "$out/libexec/virtualbox/VBoxDxVk.so" ]; then

Use a condition like stdenv.hostPlatform.isLinux, so that we notice when that so moves or is gone.
