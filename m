From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:11:04 +0000
Message-ID: <540208.rc3556506546@nixpkgs.nixlore.dev>
In-Reply-To: <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev> <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#discussion_r3556506546
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/bundle.nix b/pkgs/development/interpreters/janet/bundle.nix
> @@ -0,0 +1,36 @@
> +{
> +  stdenv,
> +  lib,
> +  makeSetupHook,
> +  callPackage,
> +  janet,
> +  janetHooks,
> +}:

`makeSetupHook` and `callPackage` are declared as inputs but not used in this file. Dropping unused arguments makes `buildJanetBundle`’s interface clearer and avoids suggesting dependencies that aren’t real.
