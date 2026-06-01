From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 01 Jun 2026 01:18:56 +0000
Message-ID: <447173.rc3331252182@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3331252182
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -50,64 +57,231 @@ class BootSpec:
> [...]
> +                run([self.initrd_secrets, tmp.name])
> +                with open(tmp.name, "rb") as f:
> +                    os.fsync(f.fileno())
> +            except subprocess.CalledProcessError:
> +                os.unlink(tmp.name)
> +                if critical:
> +                    print("failed to create initrd secrets!", file=sys.stderr)
> +                    sys.exit(1)

Probably makes more sense to just print the message and then `raise` here to re-raise the `CalledProcessError`, rather than `sys.exit`? Or, I guess the idea is that this way you don't get a whole traceback error message? (That's reasonable, just want to make sure that's what'll happen here and that that's the intent)
