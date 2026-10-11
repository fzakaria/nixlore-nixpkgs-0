From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-cli: 3.4.11 -> 3.5.1
Date: Sun, 11 Oct 2026 00:32:55 +0000
Message-ID: <568922.rc4239728623@nixpkgs.nixlore.dev>
In-Reply-To: <568922.patch.8285cc4a409d@nixpkgs.nixlore.dev>
References: <568922@nixpkgs.nixlore.dev> <568922.patch.8285cc4a409d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568922#discussion_r4239728623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
> @@ -26,6 +26,11 @@ buildGoModule (finalAttrs: {
>    # Build like upstream's release artifacts: bake the OpenAPI metadata into the binary.
>    tags = [ "aliyun_cli_packed_meta" ];
>  
> +  # Don't run go generate in the module fetching (preBuild runs before vendor/ exists).
> +  overrideModAttrs = _: {
> +    preBuild = null;

Please ammend this to the commit that introduced the breakage
