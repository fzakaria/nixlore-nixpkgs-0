From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 14:10:43 +0000
Message-ID: <553786.rc3804843380@nixpkgs.nixlore.dev>
In-Reply-To: <553786.patch.e1aa8c4d16e9@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.patch.e1aa8c4d16e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3804843380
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
> +    "test": "node --test --experimental-strip-types ./*.test.ts"

`--experimental-strip-types` is no longer needed in modern node versions as it's no longer experimental.

We should also be able to drop the explicit `./*.test.ts` if `package.json` is configured correctly. In another project I literally just run `node --test`: https://github.com/MinecraftFreecam/Freecam/blob/010d382cb3eb19509698bbee355abedc2d606c3a/ci/src/dev.ts#L36
