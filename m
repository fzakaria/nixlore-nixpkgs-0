From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 16:53:48 +0000
Message-ID: <511131.rc3132386556@nixpkgs.nixlore.dev>
In-Reply-To: <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev> <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#discussion_r3132386556
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave-origin/make-brave.nix b/pkgs/by-name/br/brave-origin/make-brave.nix
> @@ -0,0 +1,314 @@
> [...]
> +      runHook postInstall
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      runHook preInstall
> +
> +      mkdir -p $out/{Applications,bin}
> +
> +      cp -r "${appName}.app" "$out/Applications/"

This breaks the Darwin install. stdenv's default `unpackPhase` cd's into the single top-level directory inside the zip (verified against upstream, the archive is `Brave Origin Nightly.app/…`), so cwd **is** `${appName}.app`; there's no child by that name to copy.

Mirror `brave/make-brave.nix`:

```suggestion
      cp -r . "$out/Applications/${appName}.app"
```
