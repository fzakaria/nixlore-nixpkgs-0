From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Fri, 01 Aug 2025 06:22:40 +0000
Message-ID: <426493.rc2247062372@nixpkgs.nixlore.dev>
In-Reply-To: <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2247062372
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +          clientId = "206584157355-7cbe4s640tvm7naoludob4ut1emii7sf.apps.googleusercontent.com";
> +          lifetime = "24h";
> +        };
> +        microsoft = {
> +          issuer = "https://login.microsoftonline.com/9188040d-6c67-4c5b-b112-36a304b66dad/v2.0";
> +          clientId = "096ce0a3-5e72-4da8-9c86-12924b294a01";
> +          lifetime = "24h";
> +        };

Looks like this is default values used upstream

https://github.com/openpubkey/opkssh?tab=readme-ov-file#etcopkproviders

Keeping this in-sync with upstream may be difficult. We may want to leave it empty and if empty use the default config.
To do so we probably need to amend the opkssh package to run this function or extract the values another way
https://github.com/openpubkey/opkssh/blob/main/scripts/install-linux.sh#L553-L559

cc: @johnrichardrinehart @sarcasticadmin for thoughts
