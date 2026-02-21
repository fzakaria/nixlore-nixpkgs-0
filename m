From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Sat, 21 Feb 2026 05:36:04 +0000
Message-ID: <455707.rc2835858952@nixpkgs.nixlore.dev>
In-Reply-To: <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2835858952
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  buildPhase =
> +    let
> +      # https://github.com/MewPurPur/GodSVG/blob/main/export_presets.cfg
> +      preset =
> +        {
> +          "x86_64-linux" = "Linux";
> +        }
> +        .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

I wanna see if we can get a person with macos from the nix matrix to see if we can add mac here
```diff
+           "aarch64-darwin" = "macOS";
```
