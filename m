From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu-py: 0.31.0 -> 0.31.1, python3Packages.rendercanvas: 2.5.2 -> 2.6.3
Date: Mon, 29 Jun 2026 05:59:23 +0000
Message-ID: <536378.rc3489582601@nixpkgs.nixlore.dev>
In-Reply-To: <536378@nixpkgs.nixlore.dev>
References: <536378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536378#discussion_r3489582601
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/triangle.nix b/pkgs/development/python-modules/wgpu-py/triangle.nix
> @@ -0,0 +1,13 @@
> [...]
> +  python3,
> +  python3Packages,
> +  writeShellApplication,
> +}:
> +writeShellApplication {
> +  name = "wgpu-py-triangle";
> +  runtimeInputs = [
> +    (python3.withPackages (ps: [ ps.wgpu-py ] ++ ps.wgpu-py.optional-dependencies.glfw))

Just as a thought, wouldn't it be better if this used the python version the calling package was built for? That way we can more easily test the example on all supported python versions.
