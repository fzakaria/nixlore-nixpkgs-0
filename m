From: "AlJohri" <AlJohri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli2: 2.36.31 -> 2.39.3
Date: Sat, 07 Nov 2026 02:37:50 +0000
Message-ID: <581111.rc4499654519@nixpkgs.nixlore.dev>
In-Reply-To: <581111.rc4499464585@nixpkgs.nixlore.dev>
References: <581111@nixpkgs.nixlore.dev> <581111.rc4499464585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581111#discussion_r4499654519
X-GitHub-Login: AlJohri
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

Moved to its own commit, `python3Packages.awscrt: 0.36.2 -> 0.38.0` (https://github.com/NixOS/nixpkgs/pull/581111/commits/23c50ba4e), and dropped the override.
