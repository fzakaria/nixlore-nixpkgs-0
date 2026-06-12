From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:30:43 +0000
Message-ID: <530947.rc3404793552@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401358202@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401358202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404793552
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +          "*.tsx"
> +          "*.d.ts"
> +          "*.d.cts"
> +          "*.d.mts"
> +          "*.json"
> +          "*.jsonc"
> +          "*.css"
> +        ];

I may be mis-remembering, but didn't we manually exclude some of these before, like `.json`? The argument being json (for example) is almost always a generated file, and we don't want to cause friction with update-script generated formatting. Actually, I may be thinking of an editorconfig issue we had?

Otherwise, I'm fine matching `biome`'s supported file extensions as treefmt-nix does. But at least now it's an explicit list, we have the option to consider which Nixpkgs may wish to not format.
