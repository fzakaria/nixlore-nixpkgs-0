From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Tue, 07 Apr 2026 13:04:59 +0000
Message-ID: <507394.rc3045170769@nixpkgs.nixlore.dev>
In-Reply-To: <507394.patch.a15227f45e27@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev> <507394.patch.a15227f45e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#discussion_r3045170769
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

Since this is so trivial now, I'm guessing we'd save one step of indirection inlining it (but not `functionNames`) into its call sites. No clue whether that would show up on wall time or not.
