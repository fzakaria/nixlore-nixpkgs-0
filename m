From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 17:07:43 +0000
Message-ID: <474345.rc2648462547@nixpkgs.nixlore.dev>
In-Reply-To: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648462547
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
> @@ -36,8 +38,10 @@ let
>      #  - All jobs run in an unprivileged container, e.g. with image
>      #    (`local/nix`, `local/alpine`, `local/ubuntu`)
>      podman = {
> +      enabled = pkgs.stdenv.buildPlatform.isx86_64; # Due to container images. // TODO.

Perhaps replacing the TODO with a link to an issue would be great ?
