From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 20:30:22 +0000
Message-ID: <447173.rc3330887001@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3329704559@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3329704559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3330887001
X-GitHub-Login: r-vdp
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

This was because we were not using `with` and so the file had to be closed explicitly, I think the `with` got dropped for a reason while refactoring, but it seems that that reason was not there anymore now. We are using `with` again now, so `flush` is sufficient again.
