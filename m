From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:50:13 +0000
Message-ID: <505237.rc4068531592@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.1d7cc45e9db4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.1d7cc45e9db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068531592
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-transport/package.nix b/pkgs/by-name/gz/gz-transport/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    python3Packages.protobuf
> +  ];
> +
> +  postPatch = ''
> +    # The gz_TEST.cc bash-completion tests hardcode /usr/bin/bash which
> +    # doesn't exist in the Nix sandbox.
> +    substituteInPlace src/cmd/gz_TEST.cc \
> +      --replace-fail '/usr/bin/bash' '${stdenv.shell}'

Maybe send a suggestion upstream to use `/bin/sh` for greater compatibility (and so we can use `patchShebangs`)?
