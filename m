From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Mon, 31 Aug 2026 18:23:46 +0000
Message-ID: <549345.rc3897191971@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791983130@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791983130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3897191971
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +        --replace-fail \
> +          '    let mut dirs = profile_target_dirs(&workspace_root_dir()).to_vec();' \
> +          $'    let mut dirs = Vec::new();\n    #[cfg(debug_assertions)]\n    dirs.extend(profile_target_dirs(&workspace_root_dir()));'
> +
> +      # Upstream gates these test helpers on debug_assertions, but Nix runs
> +      # tests with the release profile. Keep production behavior unchanged.
> +      substituteInPlace desktop/src-tauri/src/managed_agents/storage.rs \
> +        --replace-fail $'#[cfg(debug_assertions)]\nconst DEV_MIGRATION_MARKER' \

Still open on my side, and the patch is still here. The two helpers it touches
are gated on `debug_assertions` alone, but `buildRustPackage` runs the suite in
the release profile, so the tests that call them do not compile. Widening the
gate to `#[cfg(any(debug_assertions, test))]` keeps the tests running against
the same release binary Nixpkgs ships.

I looked at the alternative of setting `checkType = "debug"` instead. That
removes the patch but tests a debug build of a release package and roughly
doubles the build, so I would rather carry the two-line patch and send it
upstream. The package comment says plainly that it has not been sent yet.

For what it is worth, the release-profile suite does run clean: 2783 passed,
0 failed, 18 ignored on aarch64-darwin.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting
this reply. I reviewed it and accept responsibility for its contents.
