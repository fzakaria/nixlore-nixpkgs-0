From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 21:25:16 +0000
Message-ID: <499915.rc2935847730@nixpkgs.nixlore.dev>
In-Reply-To: <499915.patch.73981cb14c6e@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.patch.73981cb14c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935847730
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenvNoCC,
> +  ...
> +}:
> +
> +let
> +  linuxSteam = callPackage ./linux.nix { inherit steam-unwrapped; };
> +in
> +stdenvNoCC.mkDerivation {

`linuxSteam = callPackage ./linux.nix ...` is evaluated on Darwin solely to re-export `buildRuntimeEnv` via `passthru`. This forces evaluation of the Linux `buildFHSEnv`-based derivation on Darwin, which is expected to fail (e.g., `buildFHSEnvBubblewrap` unconditionally includes `glibcLocales`, which is `null` on non-Linux, causing `buildEnv` to error). It also wires the Darwin `steam-unwrapped` into the Linux wrapper. Suggestion: avoid importing/instantiating `./linux.nix` on Darwin; either omit/`null` out `passthru.buildRuntimeEnv` on Darwin, or factor `buildRuntimeEnv` into a separate module that can be exported without constructing the Linux derivation.
