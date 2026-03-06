From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Fri, 06 Mar 2026 16:39:17 +0000
Message-ID: <486777.rc2896750274@nixpkgs.nixlore.dev>
In-Reply-To: <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev> <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#discussion_r2896750274
X-GitHub-Login: programmerlexi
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

This causes key generation for everyone that hasn't generated keys yet.
Please check `autoGenerateKeys`.
