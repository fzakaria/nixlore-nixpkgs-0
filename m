From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Tue, 26 May 2026 11:50:26 +0000
Message-ID: <524345.rc3303466753@nixpkgs.nixlore.dev>
In-Reply-To: <524345.patch.41d52e90c21c@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.patch.41d52e90c21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3303466753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -58,14 +58,14 @@ let
>        };
>        kvm = mkOption {
>          type = types.bool;
> -        default = isLinux;
> -        defaultText = lib.literalMD "`true` if built to run on Linux.";
> +        default = config.qemu.forceAccel && isLinux;

I briefly discussed this with @tfc and I the thing we came up with was to effectively do `forceAccel = mkOptionDefault requiredFeatures.kvm`.

In my understanding this would mitigate the concern of

> This makes sense but may lead tests to be scheduled on non-kvm hardware and be really slow (in both nix community build infra and companies).

no?

Haven't thought deeper about this ever since, so I might be missing some reason against that.
