From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Tue, 04 Aug 2026 14:25:42 +0000
Message-ID: <548713.rc3713426500@nixpkgs.nixlore.dev>
In-Reply-To: <548713.rc3702530157@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.rc3702530157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3713426500
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -732,14 +732,11 @@ rec {
>      script:
>      runCommand name
>        (
> -        substitutions
> +        (if __structuredAttrs then { inherit substitutions; } else substitutions)

Added docs about the default substitutions and `__structuredAttrs`, and added a release note
