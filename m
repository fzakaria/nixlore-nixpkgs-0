From: "brutalsam96" <brutalsam96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 21:49:01 +0000
Message-ID: <594651.rc4733331005@nixpkgs.nixlore.dev>
In-Reply-To: <594651.rc4731109289@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.rc4731109289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4733331005
X-GitHub-Login: brutalsam96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -605,12 +606,15 @@ def install_bootloader() -> None:
>      config_header += config_entry(
>          1, current_system_boot_spec, str(config("distroName")), time, generation
>      )
> +    if config("extraEntriesPosition") == "beforeGenerations":
> +        config_header += str(config("extraEntries"))
>      config_file = config_header + config_file

Hi there, thanks for the review. Sharp observation i did not think this part through.
``` nix
    lib.concatStrings [
      (lib.optionalString (cfg.extraConfig != "") "${lib.removeSuffix "\n" cfg.extraConfig}\n\n")
...
```
Although simple guard inside if block is the obvious solution i decided to eliminate this case in `limine.nix` and normalize it there just following pattern set by extraConfig option. Also checked with end-to-end tests.

In short, values are normalized before it hits our logic so we are guaranteed to have newline after.

Hopefully this solves the issue, let me know if you want it done other way.
