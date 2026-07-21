From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 21 Jul 2026 20:38:13 +0000
Message-ID: <524127.rc3625543530@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488156721@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488156721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3625543530
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +109,60 @@ in
> [...]
> +                A list of printers included in this class.
> +
> +                ::: {.warning}
> +                Print jobs to this class will quietly fail if there are no
> +                printers in this class. CUPS reports them as pending
> +                :::
> +              '';
> +            };

@l0b0 

Change pushed, I'm sorry for the delay.

The error message looks like this:

```
$ cat modules/printing/wrong.nix                                                    
{
  hardware.printers.ensureClasses.WRONG = {
    printers = [
      "DOESNT_EXIST"
    ];
  };
}

$ nixos-rebuild test ...
--- SNIP ---
error:
       --- SNIP ---
       error: printer DOESNT_EXIST is not specified by config.hardware.printers.ensurePrinters
Command 'nix ...' returned non-zero exit status 1.
```
