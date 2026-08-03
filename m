From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Mon, 03 Aug 2026 08:51:57 +0000
Message-ID: <548713.rc3702530157@nixpkgs.nixlore.dev>
In-Reply-To: <548713.patch.f767b4276c52@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.patch.f767b4276c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3702530157
X-GitHub-Login: ShamrockLee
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

This is neat, but the change is substantial.

It deserves good documentation, both in the Nixpkgs Reference Manual and in the release note.
