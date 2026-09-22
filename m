From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:35:23 +0000
Message-ID: <505237.rc4068476095@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068476095
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    "UNIT_SignalHandler_TEST"
> +  ];
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +    # Some test cases use $HOME
> +    export HOME=$(mktemp -d)

Why not use `writableTmpDirAsHomeHook`?
