From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glad: init at 2.0.8
Date: Sun, 07 Jun 2026 18:26:58 +0000
Message-ID: <529172.rc3369870251@nixpkgs.nixlore.dev>
In-Reply-To: <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev> <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172#discussion_r3369870251
X-GitHub-Login: acid-bong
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

1. all Python packages are getting wrapped by default, use `preFixup` instead and add `(--add-flags "--quiet")` to `makeWrapperArgs` shell variable 
```suggestion
  preFixup = ''
    makeWrapperArgs+=(--add-flags "--quiet")
  '';
```
or set a Nix attr of the same name
```suggestion
  makeWrapperArgs = [
    "--add-flags"
    "--quiet"
  ];
```
Given there's no risk of input from derivation, there's no need to use Bash.

2. is `--quiet` necessary and why?
