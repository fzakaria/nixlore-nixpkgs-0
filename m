From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 04:13:28 +0000
Message-ID: <579319.rc4420375743@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419547886@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419547886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4420375743
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-F/Dif4LBhXIDK+fnq5HDx1qEV2zm09PlH2W372O5l+c=";
> +
> +  __structuredAttrs = true;
> +
> +  env = {
> +    STRESS_SEEDS = 5;

it's to control the number of iterations a test performs. upstream has high number of iterations by default and can cause tests to run very long, especially on machines with low compute power [1].

[1] https://github.com/stalwartlabs/stalwart-migrate/blob/cb37e01e97ae60e64a3a0de3e5590b68ebfb2179/crates/migrate/tests/orchestrator.rs#L2199
