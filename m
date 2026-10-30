From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 04:16:27 +0000
Message-ID: <579319.rc4420389203@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419550709@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419550709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4420389203
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  env = {
> +    STRESS_SEEDS = 5;
> +  }
> +  // lib.optionalAttrs withFoundationDb {
> +    FDB_CLIENT_LIB_PATH = "${lib.getLib foundationdb}/lib";

I am not sure (I think `stalwart` uses pkg-config?).

 I was just following upstream build script [1]. It takes quite awhile to build this on my VMs, so wanted to avoid rebuilds. It's possible it "just works" without explicitly defining it though.

[1] https://github.com/stalwartlabs/stalwart-migrate/blob/cb37e01e97ae60e64a3a0de3e5590b68ebfb2179/.github/scripts/build-release.sh#L78
