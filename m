From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 17:41:20 +0000
Message-ID: <597271.rc4876547630@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4871582202@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4871582202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4876547630
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,78 @@
> [...]
> +
>      package = lib.mkPackageOption pkgs "lk-jwt-service" { };
>  
> -    livekitUrl = lib.mkOption {
> -      type = lib.types.strMatching "^wss?://.*";
> -      example = "wss://example.com/livekit/sfu";
> +    environment = lib.mkOption {
> +      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };

I don't really want to add any options here.
There is not much that could be sufficiently defaulted to sensible values (at most `LIVEKIT_URL` to localhost if the livekit module is enabled, but then you still need to touch both for the keys) and I don't want to document an insufficient subset of options.
Module users have to properly read the upstream documentation anyway so adding things here only risks the options going out of date (happened a lot with this project so far) or users thinking the stuff here is going to be enough.
Not having this is also part of the point of this PR over https://github.com/NixOS/nixpkgs/pull/548367.
