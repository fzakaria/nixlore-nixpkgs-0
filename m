From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 11:28:52 +0000
Message-ID: <466777.rc2576697536@nixpkgs.nixlore.dev>
In-Reply-To: <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2576697536
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = pkgs.fetchFromGitHub {
> +    owner = "n7tae";
> +    repo = "mvoice";
> +    rev = "aef3662ee6ef86ecb10a71dd686ca41a067162c0";
> +    hash = "sha256-FosfD1949shlPXq594gdqodlXM3cGKpFi68tc+/YQ4g=";
> +  };
> +
> +  buildInputs = [

No.
Please split into `buildInputs` / `nativeBuildInputs`. `nativeBuildInputs` are executable during the build process, while non-native build inputs are things like link targets.
As it stands, this is entirely unfit for cross-compilation. `gettext` for example is typically executed during configure phase on the build machine, but you are adding `gettext` of the host machine. When cross-compiling to another architecture, that would mean gettext is not executable during configure and the build fails.

Adding `strictDeps = true;` may help, as it enforces the separation between native/host deps even on non-cross builds.

If you are interested on a raspi build, you might also want to check `pkgsCross.aarch64-multiplatform.mvoice` or `pkgsCross.armv7l-hf-multiplatform.mvoice`.
