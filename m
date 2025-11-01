From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 14:06:49 +0000
Message-ID: <457517.rc2483737895@nixpkgs.nixlore.dev>
In-Reply-To: <457517.rc2483727322@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.rc2483727322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483737895
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    owner = "cosmic-utils";
> +    repo = "web-apps";
> +    rev = "2.0.1";
> +    hash = "sha256-vWEa6mSK8lhqHRU/Zgi2HUGIs37G7E28AEEWj7TSaPc=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

at least the program compiled successfully with the original lockfile: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18997621747/job/54259669730#step:4:8308

also, replacing Cargo.lock with setting `cargoLock.lockFile` isn't enough, you must also put this lockfile in the build dir, so that it matches the vendor-dir contents ([example from my config](https://codeberg.org/acidbong/nixos/src/commit/3773bfd109005965d61226cd355f141be23320f0/pkgs/hacksaw/default.nix#L25))
