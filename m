From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Tue, 10 Feb 2026 08:19:19 +0000
Message-ID: <488386.rc2786459524@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.23e1bfe1cd94@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.23e1bfe1cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2786459524
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  wheel,
> +
> +  cython,
> +  hidapi,
> +  pyserial,
> +}:
> +
> +buildPythonPackage {

```suggestion
buildPythonPackage (finalAttrs: {
```
Use `finalAttrs` pattern for `overrideAttrs`. See : https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
Same for `pymcuprog`
