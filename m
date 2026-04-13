From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.23.3 -> 0.25.4
Date: Mon, 13 Apr 2026 06:34:56 +0000
Message-ID: <508341.rc3071229063@nixpkgs.nixlore.dev>
In-Reply-To: <508341.rc3066187723@nixpkgs.nixlore.dev>
References: <508341@nixpkgs.nixlore.dev> <508341.rc3066187723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508341#discussion_r3071229063
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -1,25 +1,92 @@
> [...]
> +      fetcherVersion = 3;
> +      hash = "sha256-ldxmXpejqVN/xuWcdLYMwNPc1VZ1rdNwRrumy8Is3N4=";
> +    };
> +
> +    pnpmWorkspaces = [ "dashboard" ];
> +
> +    # Replace Google Fonts fetch with a local font from nixpkgs since
> +    # the nix sandbox has no network access.

Next.js's `next/font/google` fetches font files from Google Fonts at build time: https://github.com/vercel-labs/agent-browser/blob/6d05a9485d0517d3e34e08f95d1e06b958b3aa69/packages/dashboard/src/app/layout.tsx#L3
