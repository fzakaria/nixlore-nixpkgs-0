From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Mon, 06 Apr 2026 22:43:32 +0000
Message-ID: <473703.rc3042050605@nixpkgs.nixlore.dev>
In-Reply-To: <473703.patch.a0f2a8a1efa7@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev> <473703.patch.a0f2a8a1efa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#discussion_r3042050605
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +    # Providing 10.0 and 12.0 respectively is enough as the CMake file will automatically add the
> +    # correct compilation flags for supporting those architectures.
> +    "10.3"
> +    "12.1"
> +  ] cudaCapabilities;
> +
> +in
> +buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {

does `buildPythonPackages` not accept `stdenv` as an argument? It needs to be an override? I thought I remembered being able to do that...
