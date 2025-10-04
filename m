From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hgrep: init at 0.3.8
Date: Sat, 04 Oct 2025 15:34:45 +0000
Message-ID: <440858.rc2404054207@nixpkgs.nixlore.dev>
In-Reply-To: <440858.patch.9fc608e17192@nixpkgs.nixlore.dev>
References: <440858@nixpkgs.nixlore.dev> <440858.patch.9fc608e17192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440858#discussion_r2404054207
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hg/hgrep/package.nix b/pkgs/by-name/hg/hgrep/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Lets remove this `rec` in favor of using `rustPlatform.buildRustPackage (finalAttrs: { ... })`. This pattern allow the values to be properly updated when applying packages override
