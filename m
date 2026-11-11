From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg-troglobit: init at 4.6
Date: Wed, 11 Nov 2026 20:20:22 +0000
Message-ID: <582150.rc4542858488@nixpkgs.nixlore.dev>
In-Reply-To: <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev> <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150#discussion_r4542858488
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mg-troglobit/package.nix b/pkgs/by-name/mg/mg-troglobit/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "troglobit";
> +    repo = "mg";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uRuCDzIDO/+GhEufPP1TGhhbZ29PJ/KrZGGuIfc7B0Q=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];

```suggestion
  nativeBuildInputs = [
    autoreconfHook
    makeWrapper
  ];
  buildInputs = [ ncurses ];
```

I'd add the ncurses library, because you're currently failing a check during the configure step.

```
mg-troglobit> checking for tgoto in -lncurses... no
mg-troglobit> checking for tgoto in -lcurses... no
mg-troglobit> checking for tgoto in -ltinfo... no
mg-troglobit> checking for tgoto in -ltermcap... no
```
