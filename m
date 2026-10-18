From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.22.0 -> 0.28.0
Date: Sun, 18 Oct 2026 12:59:02 +0000
Message-ID: <574195.rc4307106204@nixpkgs.nixlore.dev>
In-Reply-To: <574195.patch.b67ec07c334c@nixpkgs.nixlore.dev>
References: <574195@nixpkgs.nixlore.dev> <574195.patch.b67ec07c334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574195#discussion_r4307106204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -64,9 +64,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      "ssm_tunnel::tests::extend_path_tests::appends_well_known_directories_after_the_inherited_ones"
> +      "theme_packages::tests::author_journeys::author_generated_archives_use_read_only_discovery_and_exact_tracked_registry_updates"
> +      "theme_packages::tests::transport::cancellation_during_redirected_download_has_no_commit_or_profile_write"
> +      "theme_packages::tests::transport::integrity_and_download_limits_leave_the_previous_installation_unchanged"
> +      "theme_packages::tests::transport::latest_and_explicit_updates_follow_one_tracked_redirect_and_preserve_preferences"
> +      "theme_packages::tests::transport_edges::latest_archive_version_drift_preserves_the_previous_package"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

I think that all the darwin failures can be fixed by adding `__darwinAllowLocalNetworking = true;`.
