From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Sat, 30 May 2026 01:53:28 +0000
Message-ID: <525650.rc3327820876@nixpkgs.nixlore.dev>
In-Reply-To: <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev> <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#discussion_r3327820876
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  # CopyrightYear will be printed to the CLI UI.
> +  # Example:
> +  #   versionToYear "2026-04-17T00-00-00Z"
> +  #   => "2026"
> +  versionToYear = version: builtins.elemAt (lib.splitString "-" version) 0;
> +in
> +buildGo126Module rec {

think `finalAttrs` is idiomatic now, see [docs](https://github.com/NixOS/nixpkgs/blob/f794a160f7297c4070aa798be3e5ba27bf7069a3/doc/languages-frameworks/go.section.md?plain=1#L16)
