From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: init at 0.18.0
Date: Sun, 14 Dec 2025 09:29:01 +0000
Message-ID: <469778.rc2616868966@nixpkgs.nixlore.dev>
In-Reply-To: <469778.patch.66890bdaca62@nixpkgs.nixlore.dev>
References: <469778@nixpkgs.nixlore.dev> <469778.patch.66890bdaca62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469778#discussion_r2616868966
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-DKxNV5oSMiltAsWIRJAre4HmmuNgZYBKJpbMBflI9y4=";
> +  };
> +
> +  pnpmDeps = pnpm_10.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 1;
> +    hash = "sha256-GygN945QzAj7fp5QeKVIaqzErqFLkjt0fg1iQGDC8Ec=";

We got a hash mismatch on darwin which indicates there is likely a case sensitivity issue...

```
error: hash mismatch in fixed-output derivation '/nix/store/1rh1v60v74ylva895nzbsxbnspbx2dcs-oxfmt-pnpm-deps.drv':
         specified: sha256-GygN945QzAj7fp5QeKVIaqzErqFLkjt0fg1iQGDC8Ec=
            got:    sha256-M6sH2zsEpnJL72uOlNC1FdeeYGuZWkoe+BhxFRq4Skk=
```
