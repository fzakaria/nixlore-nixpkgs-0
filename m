From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcat-openbsd: refactor, enable checks, 1.234-2 -> 1.238-1
Date: Sun, 16 Aug 2026 23:13:35 +0000
Message-ID: <546469.rc3793048504@nixpkgs.nixlore.dev>
In-Reply-To: <546469.patch.74ed43b24ea9@nixpkgs.nixlore.dev>
References: <546469@nixpkgs.nixlore.dev> <546469.patch.74ed43b24ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546469#discussion_r3793048504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
> @@ -2,55 +2,95 @@
> [...]
> +    runHook preCheck
> +
> +    substituteInPlace debian/tests/client-server debian/checks/netcat \
> +      --replace-fail 'PATH="/usr/bin:/bin"' ""
> +    patchShebangs debian/tests/client-server debian/checks/netcat
> +
> +    # normally built by debian/rules
> +    $CC -shared -o debian/checks/readpassphrase.so debian/checks/readpassphrase.c

```suggestion
    $CC -shared -o debian/checks/readpassphrase${stdenv.hostPlatform.extensions.sharedLibrary} debian/checks/readpassphrase.c
```
