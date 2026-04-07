From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Tue, 07 Apr 2026 13:29:19 +0000
Message-ID: <507394.rc3045314311@nixpkgs.nixlore.dev>
In-Reply-To: <507394.rc3045170769@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev> <507394.rc3045170769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#discussion_r3045314311
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -43,9 +41,16 @@ let
> [...]
> +      functionNames = [
> +        "canExecute"
> +        "emulator"
> +        "emulatorAvailable"
> +        "isCompatible"
> +        "staticEmulatorAvailable"
> +      ];
> +      removeFunctions = a: removeAttrs a functionNames;

Fwiw list literals get reallocated, so putting it in a binding should be an improvement, at least in theory.

(A constant expression optimization in Nix *was not* fruitful somehow, or not measurably so)
