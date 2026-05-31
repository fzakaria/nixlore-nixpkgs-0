From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 04:21:36 +0000
Message-ID: <447173.rc3329704423@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3329704423
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -50,64 +57,223 @@ class BootSpec:
> [...]
> +class InitrdWithSecretsWriter:
> +    source: Path
> +    initrd_secrets: Path
> +
> +    def write_boot_file(self, path: Path) -> None:
> +        # Secrets can change between rebuilds, so always rebuild from the
> +        # pristine initrd into a temp file and rename into place.
> +        tmp = tempfile.NamedTemporaryFile(

This should probably still use a `with` statement. As is, the file might not get closed if there's an exception during `copyfileobj`. (This doesn't really matter; we're short-lived and the kernel will close our files when we exit anyway, but I'd still rather just close it properly)
