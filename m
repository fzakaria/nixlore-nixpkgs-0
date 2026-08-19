From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 14:08:22 +0000
Message-ID: <553786.rc3813712836@nixpkgs.nixlore.dev>
In-Reply-To: <553786.patch.e1aa8c4d16e9@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.patch.e1aa8c4d16e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3813712836
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/package.json b/ci/github-script/package.json
> @@ -4,6 +4,10 @@
>      "Keep `@actions/core` and `@actions/github` in sync with",
>      "https://github.com/actions/github-script/blob/main/package.json."
>    ],
> +  "scripts": {
> +    "check": "tsc -p tsconfig.json",
> +    "test": "node --test"
> +  },

If we're going to introduce these npm scripts, we should use them in CI too. Otherwise they will inevitably drif out of sync.

Indeed, `check` is already out of sync: CI runs `tsc --build` and `check` runs `tsc -p tsconfig.json`. I'd suggest having `"check": "tsc --build",` and then update CI to run `npm run check` and `npm test`.
