From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Wed, 18 Mar 2026 15:23:33 +0000
Message-ID: <500725.rc2954269226@nixpkgs.nixlore.dev>
In-Reply-To: <500725.patch.ffece1b268b9@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev> <500725.patch.ffece1b268b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#discussion_r2954269226
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-tzgxffwXd331Sz1xftXNBowqud29pKvbw+Epv01xOiQ=";
> +
> +  # On aarch64-darwin, dev target needs to set panic strategy to abort
> +  # However this must be set while the flag `-Zpanic_abort_tests` is also set,
> +  # which could only be done in Rust nightly toolchain.
> +  doCheck = false;

once again, limit it to the faulty platform only
```suggestion
  doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
```
