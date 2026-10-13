From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 16:43:46 +0000
Message-ID: <570621.rc4261442846@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4260918431@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4260918431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4261442846
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,25 +25,57 @@ let
> [...]
> +            # Add the `buildPythonPackage-internal-disabled` problem whenever `disabled` appears in newArgs
> +
>              # origAttrs is a plain set here.
>              # Only build a fixed-point when newArgs is an extension
>              # to reduce allocation/GC.
>              if !(lib.isFunction newArgs) then
> -              origArgs // newArgs
> +              let

Addressed.
