From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:13:34 +0000
Message-ID: <505237.rc4121995954@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119346403@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119346403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121995954
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-msgs/package.nix b/pkgs/by-name/gz/gz-msgs/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      python3Packages.protobuf
> +    ];
> +
> +    checkInputs = [ gtest ];
> +
> +    preCheck = ''
> +      # Python tests import the protobuf bindings generated in the build tree.
> +      export PYTHONPATH=$PWD/gz_msgs_gen/python''${PYTHONPATH:+:$PYTHONPATH}

What happens if you comment out `export PYTHONPATH=$PWD/gz_msgs_gen/python:${PYTHONPATH:+:$PYTHONPATH}` and then try to build it? Perhaps `python3Packages.protobuf` is not a check, but rather a build dependency, and should be injected through `nativeBuildInputs`.
