From: "lwb-2021" <lwb-2021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Sat, 07 Mar 2026 04:00:05 +0000
Message-ID: <486777.rc2898896582@nixpkgs.nixlore.dev>
In-Reply-To: <486777.rc2896750274@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev> <486777.rc2896750274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#discussion_r2898896582
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -557,18 +557,27 @@ def install_bootloader() -> None:
>  
>          if config('secureBoot', 'enable'):
>              sbctl = os.path.join(str(config('secureBoot', 'sbctl')), 'bin', 'sbctl')
> -            if config('secureBoot', 'createAndEnrollKeys'):
> -                print("TEST MODE: creating and enrolling keys")
> +            if not os.path.exists("/var/lib/sbctl"):

> This causes key generation for everyone that hasn't generated keys yet. Please check `autoGenerateKeys`.

No, there won't be such a problem as the program exits if keys are not generated and `autoGenerateKesy` is note enabled.
```python
if config('secureBoot', 'enable') and not config('secureBoot', 'autoGenerateKeys') and not os.path.exists("/var/lib/sbctl"):
        print("There are no sbctl secure boot keys present. Please generate some.")
        sys.exit(1)
```
