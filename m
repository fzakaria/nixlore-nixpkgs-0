From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 15:15:43 +0000
Message-ID: <505206.rc3080525128@nixpkgs.nixlore.dev>
In-Reply-To: <505206.rc3080466950@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.rc3080466950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3080525128
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  ripgrep,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;

That's because you created the package with the directory name as `okapi**-ed**` but the `pname` is `okapi`. This action is searching for a package with the `pname` `okapi-ed` and failing to find it and incorrectly assuming that `pkgs.okapi-ed` doesn't have `__structuredAttrs` set to `true`.
