From: "geekiot-hub" <geekiot-hub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Sat, 13 Jun 2026 20:09:15 +0000
Message-ID: <531390.rc3408542062@nixpkgs.nixlore.dev>
In-Reply-To: <531390.rc3408202801@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.rc3408202801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3408542062
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ergohaven-entropy";
> +  version = "1.13.151";
> +  __structuredAttrs = true;
> +
> +  # TODO: switch back to ergohaven/entropy once upstream provides Cargo.lock and tags
> +  src = fetchFromGitHub {
> +    owner = "geekiot-hub";

I have addressed your comments and am now using the upstream repository instead of a fork. I've pinned the package to a specific commit and added the `Cargo.lock` file alongside the package definition. I have also submitted the necessary PRs and issues to the upstream maintainer so they can implement proper tag releases and include lock files in the near future.

Regarding the justification for adding this package to Nixpkgs: I believe this software will be an excellent alternative for configuring devices running Vial-QMK/RMK firmware. Ergohaven has a large audience (especially by split keyboard standards), so they are highly motivated to develop their project to improve the customer experience. The application already supports Windows, Linux, and macOS.

While `vial` is already in Nixpkgs, it has several drawbacks:
1. It has a number of known issues (https://discourse.nixos.org/t/via-vial-cant-find-my-keyboard/52525)
2. It lacks an active maintainer (https://github.com/NixOS/nixpkgs/commit/fbc7d4ce9a0645d6710b015e2d838d10c2e07800).
3. It hasn't been updated in over six months.

`Entropy` may be the same as `vial`, but it looks more promising (and it also doesn't have such an ugly UI as `vial`).
