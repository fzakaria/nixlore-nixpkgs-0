From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Fri, 01 Aug 2025 04:44:18 +0000
Message-ID: <429967.rc2246883790@nixpkgs.nixlore.dev>
In-Reply-To: <429967.rc2246845743@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev> <429967.rc2246845743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#discussion_r2246883790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -423,62 +418,57 @@ let
> [...]
> +          type = types.int;
> +          default = 10 * 1024 * 1024;
> +          defaultText = "10 * 1024 * 1024";
> +          description = "Maximum file size, in bytes.";
> +        };
> +        expires_after = mkOption {
> +          type = types.str;
> +          default = "1 week";

That's the upstream default according to https://prosody.im/doc/modules/mod_http_file_share#all-settings and I don't really want to deviate from that unless we have a strong reason. 😅
