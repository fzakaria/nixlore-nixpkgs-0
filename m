From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 18:58:00 +0000
Message-ID: <531952.rc3423278859@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3423278859
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/configobj/default.nix b/pkgs/pkgs-lib/formats/configobj/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  inherit (lib.types)
> +    serializableValueWith
> +    ;
> +in
> +{
> +  format =
> +    { ... }:

Very minor nit: lib (and pkgs-lib) functions should typically avoid `...` and instead have strict inputs:

```suggestion
    { }:
```)

This turns unsupported arguments from silent no-op to explicit failure.
