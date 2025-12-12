From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 12 Dec 2025 19:46:55 +0000
Message-ID: <470084.rc2615388652@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2615388652
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "noctalia-shell";
> +  version = "3.6.2";
> +  src = fetchurl {
> +    name = "noctalia-shell-v${version}.tar.gz";
> +    url = "https://github.com/noctalia-dev/noctalia-shell/archive/refs/tags/v${version}.tar.gz";
> +    hash = "sha256-TCzpzF1GTHFQPUtha6Jo82roJcTgpUCWXiO7pPF+doQ=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "noctalia-dev";
    name = "noctalia-shell";
    tag = "v${version}";
    hash = <...>;
  };
```
~~We should always build from source if it's possible, which it should be in this case (unless there are some closed-source modules I don't know about). Otherwise, the package should be suffixed with `-bin` and must set `sourceProvenance`.~~
