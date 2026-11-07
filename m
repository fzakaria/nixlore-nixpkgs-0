From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli2: 2.36.31 -> 2.39.3
Date: Sat, 07 Nov 2026 01:54:29 +0000
Message-ID: <581111.rc4499464585@nixpkgs.nixlore.dev>
In-Reply-To: <581111.patch.55fb5ffc0aa2@nixpkgs.nixlore.dev>
References: <581111@nixpkgs.nixlore.dev> <581111.patch.55fb5ffc0aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581111#discussion_r4499464585
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -19,6 +19,16 @@ let
>    py = python3 // {
>      pkgs = python3.pkgs.overrideScope (
>        final: prev: {
> +        # awscli2 requires awscrt>=0.38.0. Updating python3Packages.awscrt
> +        # rebuilds thousands of packages, so it has to go through staging.
> +        awscrt = prev.awscrt.overridePythonAttrs (prev: rec {

would update this package along with `awscli2` in a separate commit rather than adding this.
