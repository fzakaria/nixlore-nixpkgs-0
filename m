From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Wed, 07 Jan 2026 19:34:39 +0000
Message-ID: <477843.rc2669825013@nixpkgs.nixlore.dev>
In-Reply-To: <477843.patch.aa65a5eaedf1@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev> <477843.patch.aa65a5eaedf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843#discussion_r2669825013
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix

I initially planned to provide the list of default nameservers (CloudFlare DNS) from the [upstream config](https://github.com/juanfont/headscale/blob/f658a8eacd4d86edc65424b50635afed46ca4b2a/config-example.yaml#L287-L290), but I realized this would be annoying to work with in a NixOS module because user-provided nameservers would only be appended to the list.

Also, with the default setting of `dns.magic_dns = true;`, the user already has to set `dns.base_domain`. In other words, "having to think about the DNS setup" was already a requirement before.
