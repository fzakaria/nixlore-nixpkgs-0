From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 07:05:04 +0000
Message-ID: <505237.rc4119417692@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119417692
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -1,6 +1,35 @@
> [...]
> +buildPythonPackage {
> +  pname = "gz-math";
> +  inherit (gz-math) version;
> +  pyproject = false;
> +
> +  # The bindings are built by the C++ package; this just places them in
> +  # site-packages for the selected interpreter.
> +  dontUnpack = true;

Ah, I see. Yea, you should have the C++ package itself *only* build the C++ stuff, and move all the python stuff to this package. If that's why you were using propagatedbuildinputs, then that should fix that issue (and the fact that the propagated inputs would be built for the wrong python!).
