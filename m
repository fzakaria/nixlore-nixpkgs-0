From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 07:57:11 +0000
Message-ID: <436160.rc2296556871@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296556871
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      homepage = "https://github.com/s-adi-dev/nmgui";
> +      license = lib.licenses.gpl3Plus;
> +      maintainers = with lib.maintainers; [ ktechmidas ];
> +      mainProgram = "nmgui";
> +    };
> +  };
> +in
> +nmgui

There is little reason to do a let...in binding instead of just directly exposing the drv.

You did:
```nix
let
  nmgui = stdenv.mkDerivation { ... };
in
nmgui
```

Current best practice:
```nix
stdenv.mkDerivation { ... }
```

The reason this is a relatively common pattern is self-references. However, both rec and finalAttrs solve that in a way that is easier to override than let...in. So it shouldn't be needed at all.
