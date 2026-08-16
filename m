From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Sun, 16 Aug 2026 14:34:19 +0000
Message-ID: <549345.rc3791983130@nixpkgs.nixlore.dev>
In-Reply-To: <549345.patch.1b200f579bc1@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.patch.1b200f579bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3791983130
X-GitHub-Login: SuperSandro2000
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

Please try upstreaming this
