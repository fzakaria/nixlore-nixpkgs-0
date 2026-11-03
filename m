From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Tue, 03 Nov 2026 12:03:02 +0000
Message-ID: <572933.rc4454386113@nixpkgs.nixlore.dev>
In-Reply-To: <572933.patch.13d82d2ba1fb@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev> <572933.patch.13d82d2ba1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933#discussion_r4454386113
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -60,10 +65,43 @@ in
>            :::
>          '';
>        };
> +
> +      perUser = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''

Some suggestions for the description:

- Use `whether` to say what behavior this boolean toggles.
- Try to avoid vagueness or value wording (`quite tight`, `Not all of them are good` `harder or impossible`)

Something along:
```nix
description = ''
  Whether to give each user a private temporary directory, {file}`/tmp/user/<uid>`.
  For  programs that use {env}`TMPDIR` for storing temporary files.

  At the start of each PAM session, for example login or `su`, the directory is created with mode `0700` and owned by the user.
  {env}`TMPDIR`, {env}`TMP`, {env}`TEMP`, and {env}`TEMPDIR` point to it.
  {file}`/tmp/user` has mode `0711`, so users cannot list the directories of other users.
  
 Programs that use these variables no longer share a world-writable directory with other users.  
 This prevents symlink attacks and file name collisions in {file}`/tmp`.

  The directory stays after logout by default.
  Use {option}`boot.tmp.cleanOnBoot` or {option}`boot.tmp.useTmpfs` to remove it on reboot.
'';
```
