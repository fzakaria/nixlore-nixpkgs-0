From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Mon, 13 Oct 2025 10:38:07 +0000
Message-ID: <448460.rc2425892404@nixpkgs.nixlore.dev>
In-Reply-To: <448460.rc2425887850@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev> <448460.rc2425887850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#discussion_r2425892404
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -425,10 +425,22 @@ optionalAttrs allowAliases aliases
> [...]
> -    ini {
> -      listsAsDuplicateKeys = true;
> -      inherit mkKeyValue;
> +    rawFormat
> +    // {
> +      generate =
> +        name: value:
> +        builtins.warn

With this change I now succesfully get the warning:

```
$ nix-instantiate -A nixosTests.systemd-journal-upload
trace: evaluation warning: Direct use of `pkgs.formats.systemd` has been deprecated, please use `pkgs.formats.systemd { }` instead.
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/frzfvl3zwm1ldvk29mh1553cjljcjd52-vm-test-run-systemd-journal-upload.drv
```
