From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: fix variable substitution in bash
Date: Mon, 03 Nov 2025 18:37:53 +0000
Message-ID: <458156.rc2487491356@nixpkgs.nixlore.dev>
In-Reply-To: <458156@nixpkgs.nixlore.dev>
References: <458156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458156#discussion_r2487491356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
> @@ -45,7 +45,7 @@ php.buildComposerProject2 (finalAttrs: {
>        composer update --lock --no-install
>      '';
>  
> -    vendorHash = "sha256-8l5bQ+VnLOtPUspMN1f+iXo7LldPTuYqyrAeW2aVoH8=";

This `vendorHash` change is due to recent changes in Composer. I would consider this as "normal" even if it shouldn't happen.

I updated `psysh` in https://github.com/NixOS/nixpkgs/pull/458186

I ran `nix build .#psysh -L --rebuild` and it worked. I guess you can remove that part from this PR ?
