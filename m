From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 20:00:55 +0000
Message-ID: <495637.rc2874411242@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2874395243@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2874395243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2874411242
X-GitHub-Login: con-f-use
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

:question: I don't follow. This is a default value `ps: with ps; []` is the same as `ps: []`.

It's python, so it need to have a mechanism to pass a different `python???Packages` and the option has a function there, too. See `programs.xonsh`, it seems to be an idiom for python services with optional features/dependencies.
