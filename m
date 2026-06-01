From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 01 Jun 2026 07:42:35 +0000
Message-ID: <447173.rc3332424593@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3331189796@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3331189796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3332424593
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -50,64 +57,231 @@ class BootSpec:
> [...]
> +        ) as tmp:
> +            try:
> +                with open(self.source, mode="rb") as source_file:
> +                    shutil.copyfileobj(source_file, tmp)
> +                tmp.flush()
> +                run([self.initrd_secrets, tmp.name])
> +                with open(tmp.name, "rb") as f:
> +                    os.fsync(f.fileno())

Right, I'll change that.
