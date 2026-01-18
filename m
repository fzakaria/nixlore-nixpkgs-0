From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 18 Jan 2026 18:11:43 +0000
Message-ID: <458881.rc2702613417@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.815d4e1f457e@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.815d4e1f457e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2702613417
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-audit-hook.sh b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
> @@ -0,0 +1,53 @@
> [...]
> +      "--json"
> +      # Only look at the OS and CPU arch we are building for
> +      "--target-os" "@os@"
> +      "--target-arch" "@arch@"
> +      # Use the Nixpkgs database
> +      "--db" "@auditDatabase"
> +      # Ignore yanked because we cannot look that up in the sandbox
> +      "--ignore" "yanked"

It's not included in the database?
