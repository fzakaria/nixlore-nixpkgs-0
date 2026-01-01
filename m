From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Thu, 01 Jan 2026 12:27:18 +0000
Message-ID: <463627.rc2656324754@nixpkgs.nixlore.dev>
In-Reply-To: <463627.patch.55c333d65878@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev> <463627.patch.55c333d65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#discussion_r2656324754
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-ascii-render/package.nix b/pkgs/by-name/c-/c-ascii-render/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --replace-fail '/usr/local' '${placeholder "out"}'
> +  '';
> +
> +  env.NIX_CFLAGS_COMPILE =
> +    "-Wno-error"
> +    # otherwise does not find SIGWINCH
> +    + lib.optionalString stdenv.hostPlatform.isDarwin " "
> +    + "-D_DARWIN_C_SOURCE";

```suggestion
  env.NIX_CFLAGS_COMPILE =
    "-Wno-error"
    # otherwise does not find SIGWINCH
    + lib.optionalString stdenv.hostPlatform.isDarwin " -D_DARWIN_C_SOURCE";
```
