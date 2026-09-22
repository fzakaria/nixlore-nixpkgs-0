From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:46:09 +0000
Message-ID: <505237.rc4068516870@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.4922ebb5a96c@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.4922ebb5a96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068516870
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sensors/package.nix b/pkgs/by-name/gz/gz-sensors/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    eigen
> +    protobuf
> +  ];
> +
> +  cmakeFlags = [
> +    # Requires GPU/display server (unavailable in Nix sandbox);
> +    # non-rendering tests (air_pressure, altimeter, imu, etc.) still run.
> +    "-DDRI_TESTS=OFF"

You can add `mesa`/`xvfb` to `checkInputs` and get the tests to run using llvmpipe (I know this because I have some derivations that use this to do openscad renders as part of a derivation).
