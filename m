From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 01:24:56 +0000
Message-ID: <426875.rc2244151328@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2244151328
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

I’m pretty sure the extra `.` at the end of `.local.` is unintentional.
Additionally, `evt.Enriched.reverse_dns endsWith` isn’t the method used in the [upstream example][1], so I’m uncertain if this is a recommended way to accomplish this.

The `postoverflows/` namespace also seems odd to me, but might be normal.

[1]: https://docs.crowdsec.net/u/getting_started/post_installation/whitelists/#dynamic-ip-address
