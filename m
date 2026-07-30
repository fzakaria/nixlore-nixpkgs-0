From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Thu, 30 Jul 2026 22:00:13 +0000
Message-ID: <547494.rc3686538349@nixpkgs.nixlore.dev>
In-Reply-To: <547494.rc3686444765@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev> <547494.rc3686444765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#discussion_r3686538349
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +}:
> +
> +let
> +  # Ratspeak resolves its protocol crates by relative path from sibling
> +  # checkouts (../rsReticulum and friends). Upstream does not tag the
> +  # siblings together with every app release, so each one is pinned to the
> +  # revision current at the v1.0.25 release date.
> +  rsReticulum = fetchFromGitHub {

These are fetched as sources, basically the app workspace declares its protocol crates as path dependencies (path = "../rsReticulum/crates/...", no version fallback), so the build needs the sibling checkouts next to the app source, and the rs-reticulum/rs-lxmf outputs cannot fill that role.

I tried buildind the current version (v1.0.25) and it does not compile against the v1.0.1 tags those packages currently pin (11 errors in ratspeak-runtime, e.g. FIELD_REPLY_QUOTE and FIELD_REACTION missing from lxmf_core::constants).

It would also couple this package to their update cadence, so a routine r-ryantm bump of rs-reticulum could break ratspeak with no compatibility guarantee. And since rsLXST and lrgp-rs are not in nixpkgs, half of the sibling set would still need direct pins anyway, sadly.

That is why each sibling is pinned to the revision current at the app tag's date, and update.sh bumps all five together. Upstream started coordinating tags at v1.1.0-rc.1, so from the next stable release these pins can likely become plain tags.
