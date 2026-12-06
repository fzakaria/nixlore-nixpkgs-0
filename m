From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Sun, 06 Dec 2026 22:44:15 +0000
Message-ID: <596902.rc4819256764@nixpkgs.nixlore.dev>
In-Reply-To: <596902.patch.8292415e1e64@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev> <596902.patch.8292415e1e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#discussion_r4819256764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,227 @@
> [...]
> +  '';
> +
> +  # kani-compiler uses rustc's internal APIs, so it builds only against the rustc of the nightly
> +  # that Kani pins in rust-toolchain.toml, or a stable rustc branched just after it. This Kani pins
> +  # nightly-2026-09-25, and rustc 1.100 branched on 2026-09-26. Update rustc and Kani together.
> +  inherit
> +    (
> +      if rustToolchain == null then

I think it would be better if we would have less conditions like this and just always take the same path
