From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cooldown: init at 0.3.4
Date: Tue, 04 Aug 2026 10:38:15 +0000
Message-ID: <548659.rc3711548200@nixpkgs.nixlore.dev>
In-Reply-To: <548659.rc3706845373@nixpkgs.nixlore.dev>
References: <548659@nixpkgs.nixlore.dev> <548659.rc3706845373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548659#discussion_r3711548200
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-MQUr/twr2vbLgGhPavrVtnBbT4N5O0c2XFwL9+FGdqE=";
> +
> +  # Integration tests and some unit tests require network access (crates.io registry) which breaks
> +  # in the Nix sandbox.
> +  cargoTestFlags = [ "--bin=cargo-cooldown" ];
> +  checkFlags = [

Yes, because `checkFlags` are given to the test runner binary after it was compiled

otherwise we get:
https://github.com/user-attachments/assets/2d010ef9-a212-4c67-994e-9c3c98e239c4
