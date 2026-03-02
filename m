From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 22:14:42 +0000
Message-ID: <495637.rc2874933003@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2874395243@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2874395243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2874933003
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-server/package.nix b/pkgs/by-name/de/devpi-server/package.nix
> @@ -1,4 +1,27 @@
> -{ python3Packages }:
> +{
> +  lib,
> +  python3,
> +  runCommand,
> +  # configurable options
> +  extraPackages ? (ps: [ ]),

`xonsh` is the one of three packages in nixpkgs that uses this construct, every other package uses `extraPackages ? [],`

The difference is in how you override:
```sh
  xonsh.override {
    extraPackages = ps: [ python3Packages.foo ];
  }
```
vs.
```sh
  xonsh.override {
    extraPackages = [ python3Packages.foo ];
  }
```

P.S. Please don't resolve comments if you didn't fix the code.
