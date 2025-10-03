From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 03 Oct 2025 11:12:37 +0000
Message-ID: <446197.rc2401556410@nixpkgs.nixlore.dev>
In-Reply-To: <446197.rc2401489918@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev> <446197.rc2401489918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#discussion_r2401556410
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -251,6 +252,12 @@ let
>          ''))
>          (lib.concatStringsSep "\n")
>        ])
> +    +
> +      # Now we hash the contents of guiPasswordFile and use the result to update the gui password
> +      (lib.optionalString (cfg.guiPasswordFile != null) ''
> +        ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" > "$RUNTIME_DIRECTORY/password_bcrypt"

There appears to be a very slight difference in the file encoding, enough so that the authentication fails without it:

```console
$ mkpasswd -m bcrypt | tr -d "\n" > test
Password:
$ cat --show-all test
$2b$05$/f.smx9IkVPs6uI0DLvCre7eJysd.yagn4fjsQzvRG5d20m.namRC⏎
$ cat test
$2b$05$/f.smx9IkVPs6uI0DLvCre7eJysd.yagn4fjsQzvRG5d20m.namRC⏎
$ mkpasswd -m bcrypt > test
Password:
$ cat --show-all test
$2b$05$uc5o0APIjZwUIGZPLvm2T.L7bN.VH8VfXqhKvbA2XdMoGYTU3xCxW$
$ cat test
$2b$05$uc5o0APIjZwUIGZPLvm2T.L7bN.VH8VfXqhKvbA2XdMoGYTU3xCxW
```
