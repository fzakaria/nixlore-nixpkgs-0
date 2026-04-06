From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] audio-share: new module and package init a v0.3.4
Date: Mon, 06 Apr 2026 08:04:23 +0000
Message-ID: <506760.rc3038498503@nixpkgs.nixlore.dev>
In-Reply-To: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev> <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760#discussion_r3038498503
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "audio-share";
> +  version = "0.3.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mkckr0/audio-share/releases/download/v${version}/audio-share-server-cmd-linux.tar.gz";
> +    hash = "sha256-3PJculwZ8L7YwS7Hw3RSHlx9mL5Q0M6YhiUWELtDUk8=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "mkckr0";
    repo = "audio-share";
    tag = finalAttrs.version;
    hash = "sha256-3PJculwZ8L7YwS7Hw3RSHlx9mL5Q0M6YhiUWELtDUk8=";
  };
```
check out [fetchFromGitHub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub)!
