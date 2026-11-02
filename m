From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Mon, 02 Nov 2026 21:01:12 +0000
Message-ID: <582268.rc4447694329@nixpkgs.nixlore.dev>
In-Reply-To: <582268.patch.cf9a0df70968@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev> <582268.patch.cf9a0df70968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#discussion_r4447694329
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
> @@ -60,6 +60,18 @@
> [...]
> +
> +        # systemd v262 measures volume keys through the io.systemd.PCRExtend
> +        # Varlink service instead of extending the TPM itself, and
> +        # systemd-cryptsetup ignores a failed measurement. The socket is only
> +        # pulled in by sockets.target, which comes after cryptsetup.target, so
> +        # it would be too late.
> +        systemd.sockets."systemd-pcrextend" = {
> +          overrideStrategy = "asDropin";

Why `asDropin`?
