From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Wed, 04 Mar 2026 02:35:12 +0000
Message-ID: <472492.c3994858674@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3994858674
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needing to rebuild a package just to change its runtime config is an unusual convention. Generally, packages in nixpkgs respect the files in `/etc` and use modules to aid in configuration and reproducibility. The package is already not perfectly pure as it's patched to use the certificates from `/etc`.

The trouble here is that openssl isn't a regular package that you explicitly configure yourself an instance of to run on your system but rather a library you implicitly use by using (practically) any program that does crypto.

A file in /etc therefore becomes global configuration state for nearly any application you will run and we should avoid such global state wherever possible.

The cert bundle is a standardised format with a very small set of possible variances. The openssl config file is most certainly not.

> If that's the main concern then perhaps we could restrict only the legacy 1.1 and 3.0 versions and let the main one use the system-wide config?

The trouble is that, should there be a openssl 4.0 that breaks config file ABI, apps compiled against our 3.0 will break.

***

Could anyone with a use-case for openssl config please try whether the env var I found can be used to control it? That would solve this issue as env vars are easy enough to scope for any use-case.
