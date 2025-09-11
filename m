From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 22:35:13 +0000
Message-ID: <440251.rc2342477401@nixpkgs.nixlore.dev>
In-Reply-To: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342477401
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +282,63 @@ in
> [...]
> +                stateDir=/var/lib/tpm2-udev-trigger
> +                mkdir -p $stateDir
> +                newHash=${udevHash}
> +                hashFile=$stateDir/hash.txt
> +
> +                # if file exists, read old hash
> +                if [ -f $hashFile ]; then
> +                  oldHash=$(cat $hashFile)

```suggestion
                  oldHash="$(< $hashFile)"
```
