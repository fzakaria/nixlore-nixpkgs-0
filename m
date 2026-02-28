From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Sat, 28 Feb 2026 20:46:04 +0000
Message-ID: <486691.rc2867872477@nixpkgs.nixlore.dev>
In-Reply-To: <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev> <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#discussion_r2867872477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
> @@ -21,14 +26,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      wrapProgram "$out/bin/bf_tar" --prefix PATH : "${lib.makeBinPath [ pax ]}"
> -  '';
> +  ''
> +  # Only supports upgrading through various db versions, not useful for
> +  # other database types.
> +  + (lib.optionalString (dbName != "db") ''
> +    rm "$out/bin/bogoupgrade"
> +  '');

```suggestion
  ++ lib.optionalString (dbName != "db") ''
    rm "$out/bin/bogoupgrade"
  '';
```
