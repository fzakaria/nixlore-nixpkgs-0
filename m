From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 18 Sep 2025 19:06:06 +0000
Message-ID: <440251.rc2360789017@nixpkgs.nixlore.dev>
In-Reply-To: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2360789017
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +305,69 @@ in
> [...]
> +                  oldHash=""
> +                fi
> +
> +                if [ "$oldHash" != "$newHash" ]; then
> +                  echo "TPM udev rules changed, triggering udev"
> +                  ${config.systemd.package}/bin/udevadm trigger --subsystem-match=tpm --action=change
> +                  ${config.systemd.package}/bin/udevadm trigger --subsystem-match=tpmrm --action=change
> +                  done

```suggestion
```

Tests fail because this line is still there
