From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 02:03:13 +0000
Message-ID: <432526.rc2328440846@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328440846
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -0,0 +1,10 @@
> [...]
> +  toPythonModule,
> +}:
> +
> +toPythonModule (
> +  pkgs.gz-math.override {
> +    withPython = true;
> +  }
> +)

```suggestion
{
  pkgs,
  toPythonModule,
  python3Packages
}:

toPythonModule (
  pkgs.gz-math.override {
    withPython = true;
    inherit python3Packages;
  }
)
```
