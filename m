From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charcoal: init at 0.3.2
Date: Tue, 19 May 2026 17:53:43 +0000
Message-ID: <493881.rc3268423958@nixpkgs.nixlore.dev>
In-Reply-To: <493881.patch.0e30db5bb478@nixpkgs.nixlore.dev>
References: <493881@nixpkgs.nixlore.dev> <493881.patch.0e30db5bb478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493881#discussion_r3268423958
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charcoal/package.nix b/pkgs/by-name/ch/charcoal/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    alsa-lib
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/charcoal \
> +      --prefix PATH : ${lib.makeBinPath [ didyoumean ]}
> +  '';

```
postInstall =
  lib.optionalString withAutocorrect ''
    # wrapping the program...
  ''
```

This together with the above should make it overridable.
