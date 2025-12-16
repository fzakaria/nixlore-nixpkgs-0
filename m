From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 16 Dec 2025 07:28:00 +0000
Message-ID: <470920.rc2622120265@nixpkgs.nixlore.dev>
In-Reply-To: <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2622120265
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    fetchSubmodules = true;
> +    hash = "sha256-YQqcpdehfC9UE1OowC1/YUw2eWgbLWMbAJ3V5tVmtiU=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/trunk";
> +
> +  nativeBuildInputs = [
> +    gettext

Looks like you've enabled NLS.  Does the program link to libintl?  If so, please also add this to `buildInputs`.

https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview
