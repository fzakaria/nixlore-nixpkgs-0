From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Mon, 07 Dec 2026 13:57:45 +0000
Message-ID: <537239.rc4826359372@nixpkgs.nixlore.dev>
In-Reply-To: <537239.rc3514561150@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.rc3514561150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r4826359372
X-GitHub-Login: 30350n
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

Leaving either of these options unset results in:
```
Error: failed to serialize value to toml

Caused by:
    unsupported unit type
```
