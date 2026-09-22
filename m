From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:40:29 +0000
Message-ID: <505237.rc4068495749@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.1519da394179@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.1519da394179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068495749
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-msgs/package.nix b/pkgs/by-name/gz/gz-msgs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # Python tests need generated protobuf bindings from the build tree and
> +    # google.protobuf from the Nix store, neither of which is on PYTHONPATH
> +    # by default in the sandbox.
> +    export PYTHONPATH=$PWD/gz_msgs_gen/python:${python3Packages.protobuf}/${python3Packages.python.sitePackages}:$PYTHONPATH
> +  '';

Again, this suggests a misconfigured `checkInputs`
