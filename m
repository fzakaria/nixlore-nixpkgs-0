From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Mon, 08 Jun 2026 21:37:48 +0000
Message-ID: <526515.c4653776153@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4653776153
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One possibility is that we need to actually add a patch to OpenSSH that we dropped for 10.3. Can you get around this by tweaking this line to unconditionally apply these patches, or do those fail to apply?
> 
> https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs%2Ftools%2Fnetworking%2Fopenssh%2Fcommon.nix#L75

The first two patchs (pkcs11-fetchkey-error-to-debug.patch, pkcs11-fix-pinentry.patch) are merged in OpenSSH 10.3p1.
Manually running the unpackPhase of NixOS 26.05 openssh package confirms that.
