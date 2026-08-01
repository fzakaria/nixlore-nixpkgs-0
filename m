From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-monitor: enable GPU monitoring
Date: Sat, 01 Aug 2026 00:02:32 +0000
Message-ID: <547684.rc3694014454@nixpkgs.nixlore.dev>
In-Reply-To: <547684.rc3693689250@nixpkgs.nixlore.dev>
References: <547684@nixpkgs.nixlore.dev> <547684.rc3693689250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547684#discussion_r3694014454
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
> @@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      just
>      libcosmicAppHook
>      rustPlatform.bindgenHook
> +    autoAddDriverRunpath # for GPU monitoring

No, but the aforementioned case was the same: https://github.com/NixOS/nixpkgs/blob/55096b0ce13784d4f6420059c5627475fa26ebb1/pkgs/by-name/bt/btop/package.nix#L31-L33.
We concluded that as `autoAddDriverRunpath` only makes sense when a user has an NVIDIA GPU, it shouldn't affect the hash of the base default derivation.

But TBH, I'm fine with this too. It makes the package more flexible by default.
