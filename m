From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sat, 17 Jan 2026 14:09:29 +0000
Message-ID: <472492.c3763861735@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3763861735
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to keep this config out of a global path if possible IMHO.

Needing to rebuild a package just to change its runtime config is an unusual convention. Generally, packages in nixpkgs respect the files in `/etc` and use modules to aid in configuration and reproducibility. The package is already not perfectly pure as it's patched to use the certificates from `/etc`.

> A global `/etc/ssl/openssl.cnf` also does not work with e.g. different OpenSSL versions in parallel in the nix store, which should pick up different settings. 

If that's the main concern then perhaps we could restrict only the legacy 1.1 and 3.0 versions and let the main one use the system-wide config?
