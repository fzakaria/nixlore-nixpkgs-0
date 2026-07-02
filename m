From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 17:30:46 +0000
Message-ID: <537239.rc3515002665@nixpkgs.nixlore.dev>
In-Reply-To: <537239.rc3514561150@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.rc3514561150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3515002665
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";
> +
> +    settings = mkOption {
> +      type = lib.types.submodule {
> +        freeformType = format.type;
> +
> +        options = {
> +          ui.default-command = mkOption {

Well, the first default command setting is recommended to be configured every time `jj` is ran without a subcommand, so it felt like a good 'hook' into using the module. The other one was pretty arbitrary, just something that I found myself wanting configured system-wide as a new user.

I can remove one or either if you'd like. Certainly I won't be adding all of the settings, that would be far too many and isn't recommended.
