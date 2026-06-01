From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 01 Jun 2026 07:39:53 +0000
Message-ID: <447173.rc3332405433@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3331252182@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3331252182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3332405433
X-GitHub-Login: r-vdp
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

Yeah indeed, it's meant to give a clear error message instead of a stack trace. Since this is an issue on the system and not a bug in the script, the stack trace would not be useful and would just produce noise, making it a lot harder for the user to see the actual error message.
