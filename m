From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 19:57:39 +0000
Message-ID: <495637.rc2874395243@nixpkgs.nixlore.dev>
In-Reply-To: <495637.patch.b3f02b0c5b8b@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.patch.b3f02b0c5b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2874395243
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

Should be `extraPackages ? []`

The `(ps: )` part is used if there's a `with` statement in front or if you need to have the override prefixed (see my prior note).
