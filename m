From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 12:11:21 +0000
Message-ID: <434081.rc2280398038@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280398038
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  propagatedUserEnvPkgs = [ radicle-node ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}

```suggestion
      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
```

This makes it easier for the user to use a custom version of `radicle-node` and only use the one provided here as a fallback.
