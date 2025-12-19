From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 15:20:05 +0000
Message-ID: <472380.rc2635429856@nixpkgs.nixlore.dev>
In-Reply-To: <472380.patch.312848e06135@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.patch.312848e06135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635429856
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
> @@ -12,14 +11,14 @@
> [...]
>      owner = "prisma";
>      repo = "prisma-engines";
>      rev = version;
> -    hash = "sha256-icFgoKIrr3fGSVmSczlMJiT5KSb746kVldtrk+Q0wW8=";
> +    hash = "sha256-z3GdnrLEMJIGPKXXbz2wrbiGpuNlgYxqg3iYINYTnPI=";
>    };
>  
>    cargoHash = "sha256-PgCfBcmK9RCA5BMacJ5oYEpo2DnBKx2xPbdLb79yCCY=";

This probably needs to be updated too, I'm seeing version 6.19.0 for vendored dependencies in [build logs](https://github.com/aqrln/nixpkgs-review-gha/actions/runs/20374098615/job/58547902949) since it's a FOD:

```
...
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/darling-0.20.11
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/darling_core-0.20.11
prisma_6-pnpm-deps> Progress: resolved 1491, reused 0, downloaded 1480, added 489
prisma_7-pnpm-deps> Progress: resolved 1557, reused 0, downloaded 1445, added 408
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/darling_macro-0.20.11
prisma_6-pnpm-deps> Progress: resolved 1491, reused 0, downloaded 1480, added 684
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/dashmap-5.5.0
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/data-encoding-2.4.0
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/deranged-0.3.11
prisma_6-pnpm-deps> Progress: resolved 1491, reused 0, downloaded 1480, added 503
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/derive-syn-parse-0.2.0
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/derive-where-1.6.0
prisma_7-pnpm-deps> Progress: resolved 1557, reused 0, downloaded 1450, added 408
prisma-engines_6> Unpacking to /nix/store/0qjydpxqy50vpv5mdnx9d7zalz4hj2xf-prisma-engines_6-6.19.0-vendor/derive_more-0.99.20
...
```
