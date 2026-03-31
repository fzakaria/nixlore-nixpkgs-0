From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 17:29:49 +0000
Message-ID: <497465.rc3017300059@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3014393585@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3014393585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3017300059
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pingdotgg";
> +    repo = "t3code";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HOPiA8X/FzswKGmOuYKog3YIn5iq5rJ/7kDoGhN11x0=";
> +  };
> +
> +  node_modules = stdenvNoCC.mkDerivation {

I changed `nodeModules` from a derivation attribute to a local `let` binding, so it is no longer introduced as an attribute on the final package.
