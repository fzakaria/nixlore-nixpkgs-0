From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Wed, 02 Sep 2026 09:13:25 +0000
Message-ID: <558575.rc3912545381@nixpkgs.nixlore.dev>
In-Reply-To: <558575.rc3907128502@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.rc3907128502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3912545381
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -66,6 +68,19 @@ buildNpmPackage (finalAttrs: {
>      npx tsgo -p packages/client/tsconfig.build.json
>      npm run build --workspace=packages/coding-agent
>  
> +    pushd packages/coding-agent

bun build --compile takes ./dist/bun/cli.js, which is created via npm run build --workspace=packages/coding-agent, just as workspace dependencies are built via tsgo. This corresponds to the upstream build:binary
