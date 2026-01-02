From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg3_utils: fix hard coded paths in scripts
Date: Fri, 02 Jan 2026 09:23:55 +0000
Message-ID: <476034.rc2657211898@nixpkgs.nixlore.dev>
In-Reply-To: <476034.patch.f94bbf885448@nixpkgs.nixlore.dev>
References: <476034@nixpkgs.nixlore.dev> <476034.patch.f94bbf885448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476034#discussion_r2657211898
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg3_utils/package.nix b/pkgs/by-name/sg/sg3_utils/package.nix
> @@ -4,22 +4,31 @@
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace scripts/rescan-scsi-bus.sh \
> +      --replace-fail '[ ! -x /usr/bin/sg_turs ]' '! command -v sg_turs >/dev/null 2>&1' \
> +      --replace-fail '[ ! -x /usr/bin/sg_luns ]' '! command -v sg_luns >/dev/null 2>&1' \
> +      --replace-fail '[ -x /usr/bin/sg_inq ]' 'command -v sg_inq >/dev/null 2>&1' \
> +      --replace-fail '/usr/bin/sg_inq not present' 'sg_inq not present'

```suggestion
      --replace-fail '/usr/bin/sg_' "$out/bin/sg_"
```
