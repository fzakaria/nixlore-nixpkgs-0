From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdenticon-cli: init at 3.3.0
Date: Mon, 11 Aug 2025 11:41:58 +0000
Message-ID: <432643.rc2266450874@nixpkgs.nixlore.dev>
In-Reply-To: <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
References: <432643@nixpkgs.nixlore.dev> <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432643#discussion_r2266450874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdenticon-cli/package.nix b/pkgs/by-name/jd/jdenticon-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "jdenticon-cli";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "dmester";
> +    repo = "jdenticon";
> +    rev = version;
> +    hash = "sha256-uOPNsfEreC7F+Y0WWmudZSPnGxqarna0JPOwQyK6LiQ=";
> +  };

```suggestion

buildNpmPackage (finalAttrs: {
  pname = "jdenticon-cli";
  version = "3.3.0";

  src = fetchFromGitHub {
    owner = "dmester";
    repo = "jdenticon";
    tag = finalAttrs.version;
    hash = "sha256-uOPNsfEreC7F+Y0WWmudZSPnGxqarna0JPOwQyK6LiQ=";
  };

```

Use `finalAttrs` pattern
