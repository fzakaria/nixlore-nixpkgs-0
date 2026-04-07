From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Tue, 07 Apr 2026 13:31:11 +0000
Message-ID: <507394.rc3045325510@nixpkgs.nixlore.dev>
In-Reply-To: <507394.patch.a15227f45e27@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev> <507394.patch.a15227f45e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#discussion_r3045325510
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -254,6 +254,27 @@ lib.runTests (
> [...]
> +        actual = lib.filter (n: builtins.isFunction sys.${n}) (builtins.attrNames sys);
> +        expected = lib.sort lib.lessThan [
> +          "canExecute"
> +          "emulator"
> +          "emulatorAvailable"
> +          "isCompatible"
> +          "staticEmulatorAvailable"
> +        ];

It's not obvious that these were intentionally duplicated, yet the correctness of them depends on them being equal.
