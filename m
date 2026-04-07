From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Tue, 07 Apr 2026 13:08:58 +0000
Message-ID: <507394.rc3045192640@nixpkgs.nixlore.dev>
In-Reply-To: <507394.rc3045170769@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev> <507394.rc3045170769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#discussion_r3045192640
X-GitHub-Login: emilazy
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

I suspect we could save even more by simply storing a version without the functions in a `_withoutFunctions` field of the system structure inside `lib.systems.elaborate`. Then it could be a direct comparison rather than recomputing it a hundred times.

Pitfall: you have to take it into account when modifying the structure. But I think this is a problem we have already and solve by making sure stuff goes through `lib.systems.elaborate` at the correct points. I'd check `pkgsi686Linux` and `pkgsStatic` behave correctly though.
