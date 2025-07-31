From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 11:57:05 +0000
Message-ID: <426875.rc2245175773@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2244151328@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2244151328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2245175773
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,945 @@
> [...]
> +                      description = "Whitelist my reverse DNS";
> +                      whitelist = {
> +                        reason = "Don't ban me";
> +                        expression = [
> +                          "evt.Enriched.reverse_dns endsWith '.local.'"
> +                        ];
> +                      };
> +                    }

I now notice that many of the examples on [this page][1] actually do use `evt.Enriched.reverse_dns endsWith`; however, the comments seem to indicate a bunch of other prerequisites.

Whatever example is used, I suggest we stick to only [IANA example domains][2] and `.local.` domains for documentation purposes.

[1]: https://docs.crowdsec.net/docs/whitelist/format/#whitelist
[2]: https://example.com/
