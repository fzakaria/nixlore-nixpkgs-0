From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:48:53 +0000
Message-ID: <505237.rc4068526852@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068526852
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,275 @@
> [...]
> +    # gz.sim, gz.common, gz.math and sdformat
> +    local pydir=$(mktemp -d)
> +    mkdir -p $pydir/gz
> +    cp $PWD/lib/sim* $pydir/gz/
> +    cp $PWD/lib/common* $pydir/gz/
> +    ln -s ${gz-math}/lib/python/gz/math* $pydir/gz/
> +    ln -s ${sdformat}/lib/python/sdformat* $pydir/
> +    export PYTHONPATH=$pydir:$PYTHONPATH

Something feels very off about the way this is assembled. Why can't these be added to `checkInputs`?
