From: "nooneknowspeter" <nooneknowspeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glad: init at 2.0.8
Date: Mon, 08 Jun 2026 00:46:16 +0000
Message-ID: <529172.rc3370376970@nixpkgs.nixlore.dev>
In-Reply-To: <529172.rc3369870251@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev> <529172.rc3369870251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172#discussion_r3370376970
X-GitHub-Login: nooneknowspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glad/package.nix b/pkgs/by-name/gl/glad/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  dependencies = with python3Packages; [
> +    jinja2
> +  ];
> +
> +  postFixup = "wrapProgram $out/bin/glad --add-flags '--quiet'";

the --quiet is a flag to disable debug/logging statements so i figured adding that would help, so running `glad` would run `glad --quiet`

in the project root; glad, when you run the module with `python -m glad` since this module is setup in the `pyproject.toml` of the project
```toml
[project.scripts]
glad = "glad.__main__:main"
```
it runs it in quiet mode; no debug statements/logs

for some reason when built with nix it is not suppressed, i am contemplating about removing this as this can also be packaged as a python package; the debug statements could be beneficial but i would like the application to be used in "release mode"
```sh
nixpkgs on  init/glad [$!] on   (us-east-1) took 2s
❯ ./result/bin/glad
[07.06.2026 20:42:14][DEBUG	][glad.plugin	]: loaded language c: <class 'glad.generator.c.__init__.CGenerator'>
[07.06.2026 20:42:14][DEBUG	][glad.plugin	]: loaded language rust: <class 'glad.generator.rust.__init__.RustGenerator'>
usage: glad [-h] [--version] --api API [--extensions EXTENSIONS] [--merge] --out-path OUT_PATH [--quiet] [--reproducible] {c,rust} ...
glad: error: the following arguments are required: --api, --out-path

nixpkgs on  init/glad [$!] on   (us-east-1)
❯ ./result/bin/glad --quiet
usage: glad [-h] [--version] --api API [--extensions EXTENSIONS] [--merge] --out-path OUT_PATH [--quiet] [--reproducible] {c,rust} ...
glad: error: the following arguments are required: --api, --out-path
```
