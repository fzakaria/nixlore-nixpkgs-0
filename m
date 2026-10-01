From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Thu, 01 Oct 2026 14:02:25 +0000
Message-ID: <569006.rc4156261474@nixpkgs.nixlore.dev>
In-Reply-To: <569006.patch.5987a28db731@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev> <569006.patch.5987a28db731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#discussion_r4156261474
X-GitHub-Login: PatrickDaG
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

I think you have to set [knownVulnerabilities](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#knownvulnerabilities-var-meta-knownvulnerabilities) as that seems to be used for security checks(https://github.com/NixOS/nixpkgs/blob/a0dfce9edd4d356b84ecce4aa49368ecdfc1b7d9/pkgs/stdenv/generic/check-meta.nix#L162)
