From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Thu, 13 Aug 2026 18:16:45 +0000
Message-ID: <546545.rc3777980957@nixpkgs.nixlore.dev>
In-Reply-To: <546545@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3777980957
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bohay/package.nix b/pkgs/by-name/bo/bohay/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  cargoHash = "sha256-5EU4HKlX64J6Y9s07oQkCdLBK/B+SXRkLGJOpUC1q4M=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # The test suite spawns real PTYs, `ps`, and child processes and reads $HOME,
> +  # all awkward inside the Nix sandbox; upstream CI runs the full suite on every
> +  # push, so the package build just compiles the release binary.
> +  doCheck = false;

Can *any* of the tests be run?  If not, would it be possible to do an [install check](https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase)?
