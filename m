From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 04:50:56 +0000
Message-ID: <509954.rc3315404207@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3315404207
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +      settings = mkOption {
> +        type = configFormat.type;
> +        default = {
> +          # Config needs to be non-empty, otherwise unpackerr
> +          # crashes. debug=false is the default value.
> +          debug = false;
> +        };

I cannot reproduce this nor locate it anywhere in source. Both testing and tracing through the logic from source, it looks to me like an empty config just leads to unpackerr idling (as it should without anything configured), not crashing. Can you post any crash logs you're getting?
```suggestion
        default = { };
```
