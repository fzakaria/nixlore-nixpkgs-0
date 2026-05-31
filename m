From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 04:21:47 +0000
Message-ID: <447173.rc3329704559@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3329704559
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -50,64 +57,223 @@ class BootSpec:
> [...]
> +            delete=False,
> +            prefix=path.name,
> +            suffix=".tmp",
> +        )
> +        try:
> +            with open(self.source, mode="rb") as source_file:
> +                shutil.copyfileobj(source_file, tmp)
> +            tmp.close()

Why was `flush()` not good enough for this before?
