From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 10 Jun 2026 16:54:34 +0000
Message-ID: <530421.rc3390038900@nixpkgs.nixlore.dev>
In-Reply-To: <530421.rc3389961177@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev> <530421.rc3389961177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#discussion_r3390038900
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    cargoSetupHook
> +    maturinBuildHook
> +    protoc
> +  ];
> +
> +  buildInputs = [
> +    protobuf
> +  ];

`protobuf` here is a native C++ library needed at build/link time for the Rust code
  (prost/tonic), not a Python runtime dependency — so it can't go in `dependencies`,
  which expects Python packages. This mirrors `python3Packages.datafusion`, which is
  also a maturin/Rust package and likewise has `protoc` in `nativeBuildInputs` and
  `protobuf` in `buildInputs`. The compiled `_native.abi3.so` links it statically, so
  there's nothing to propagate to consumers.
