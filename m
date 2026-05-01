From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Fri, 01 May 2026 19:28:01 +0000
Message-ID: <512148.rc3174820837@nixpkgs.nixlore.dev>
In-Reply-To: <512148.rc3171843046@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.rc3171843046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3174820837
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/virtualbox.nix b/nixos/modules/hardware/video/virtualbox.nix
> @@ -4,7 +4,19 @@ let
> [...]
> -    kernelPackages.virtualboxGuestAdditions
> -  ];
> +  config = lib.mkIf (lib.elem "virtualbox" videoDrivers) {
> +    assertions = [
> +      {
> +        assertion = lib.versionOlder kernelPackages.kernel.version "7.0";
> +        message = ''
> +          The `virtualbox` video driver provided by VirtualBox Guest Additions is not supported on Linux Kernel 7.0 and later.

Sorry, but I don't understand your point. 

> it sounds like it's vbox's fault

They are the ones who deprecated it, so it kinda is :sweat_smile:
Obviously, they are free to make whatever decisions they wish, as the project is theirs, but it doesn't change the fact that they deprecated it.

Either way, what I meant in the assertion message is that NixOS doesn't support the `virtualbox` video driver in Linux Kernel 7.0+, which is a decision that I took in making this PR. Without downstream patching of the source code, the kmod won't even compile, and I don't think we want to spend time keeping patches for vboxvideo up-to-date even when there are better alternatives out there - as described in the changelog.

> while it should be addressed in downstream package

I'd say that's a decision for the downstream package repository to make, in this case, nixpkgs.

My version of the PR tries to be as faithful as possible to the original source code, so I won't address it in this PR. If nixpkgs wants to support the `vboxvideo` kmod, another version of the PR that adds support for it can be merged instead.
