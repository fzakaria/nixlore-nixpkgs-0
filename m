From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 17:12:34 +0000
Message-ID: <440251.rc2344960558@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342483176@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342483176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2344960558
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +282,63 @@ in
> [...]
> +                if [ "$oldHash" != "$newHash" ]; then
> +                  echo "TPM udev rules changed, triggering udev"
> +                  for i in $(seq 0 9); do
> +                    if [ -e /dev/tpm$i ]; then
> +                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpm$i --action=change
> +                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpmrm$i --action=change
> +                    fi
> +                  done

I shouldn't have included that -- I mean `/sys/class/tpm/* /sys/class/tpmrm/*`, which is _just_ the TPM and TPM resource manager devices however they're named.

What I find gross about the for loop is that it's assuming too much: that the names are numbered, that there are at most 10 entries, that the names in the identical in `/dev`, and so on.
