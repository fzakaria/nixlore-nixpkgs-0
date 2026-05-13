From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 07:01:13 +0000
Message-ID: <519665.rc3232149049@nixpkgs.nixlore.dev>
In-Reply-To: <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev> <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#discussion_r3232149049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
> @@ -10,7 +10,19 @@ buildNpmPackage (finalAttrs: {
> [...]
> +  # provide a minimal stub — the re-exported types are compile-time only and
> +  # do not affect the runtime bundle.
> +  preBuild = ''
> +    cat > src/lib/api-generated.ts << 'STUB'
> +    export type paths = Record<string, never>;
> +    export type components = Record<string, never>;
> +    STUB
> +  '';

Please use a patch for this
