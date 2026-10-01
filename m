From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Thu, 01 Oct 2026 17:51:11 +0000
Message-ID: <569006.rc4158627178@nixpkgs.nixlore.dev>
In-Reply-To: <569006.rc4156261474@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev> <569006.rc4156261474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#discussion_r4158627178
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/firefox-esr-140.nix b/pkgs/by-name/zo/zotero/firefox-esr-140.nix
> @@ -0,0 +1,59 @@
> [...]
> +        version = lib.removeSuffix "esr" version;
> +      };
> +      purlParts = {
> +        type = "generic";
> +        spec = "firefox@${lib.removeSuffix "esr" version}";
> +      };
> +    };
> +    insecure = true;

Wait two weeks and I'll give you a list of new CVEs. Also note that hydra won't build packages flagged insecure.
