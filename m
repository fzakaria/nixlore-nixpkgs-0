From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:42:28 +0000
Message-ID: <505237.rc4068503246@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.aa145dfd74e9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.aa145dfd74e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068503246
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-physics/package.nix b/pkgs/by-name/gz/gz-physics/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    # In Nix, the dartsim plugin is a shared library loaded via dlopen(RTLD_LOCAL),
> +    # which causes RTTI fragmentation on macOS.
> +    "COMMON_TEST_collisions_dartsim"
> +  ];
> +
> +  preCheck = ''
> +    # Some test cases use $HOME
> +    export HOME=$(mktemp -d)

writableTmpDirAsHomeHook
