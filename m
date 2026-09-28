From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 11:47:20 +0000
Message-ID: <505237.rc4121774585@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119410091@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119410091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121774585
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -1,6 +1,35 @@
> [...]
> -toPythonModule (pkgs.gz-math)
> +let
> +  gz-math = pkgs.gz-math.override { python3Packages = python.pkgs; };
> +in
> +buildPythonPackage {
> +  pname = "gz-math";
> +  inherit (gz-math) version;
> +  pyproject = false;

Well, this is because it doesn't use the Python Setup Tools or any other Python packaging system. In fact, I'm not really sure how you can produce Python bindings from it. It's pure C++ code.
