From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 11:14:53 +0000
Message-ID: <550500.rc3748957487@nixpkgs.nixlore.dev>
In-Reply-To: <550500.patch.7045e3afe125@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.patch.7045e3afe125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3748957487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/tsconfig.json b/ci/github-script/tsconfig.json
> @@ -0,0 +1,8 @@
> +{
> +  "extends": "@tsconfig/node24/tsconfig.json",
> +  "compilerOptions": {
> +    "allowJs": true,
> +    "checkJs": true,
> +    "noEmit": true,
> +  }

I think we need some more options to ensure node can run typescript without any compilation step. In particular, I think we need to enforce [`erasableSyntaxOnly`](https://www.typescriptlang.org/tsconfig/#erasableSyntaxOnly).

I'm on my phone (without immediate laptop access), so I asked a LLM to suggest the relevant options. Use with caution:
```jsonc
{
  "extends": "@tsconfig/node24/tsconfig.json",
  "compilerOptions": {
    "erasableSyntaxOnly": true,      // ❌ Throws errors on enums, namespaces, and parameter properties
    "verbatimModuleSyntax": true,    // 📦 Enforces explicit "import type" syntax
    "allowImportingTsExtensions": true, // 📝 Allows you to import .ts files directly
    "noEmit": true                   // 🚫 Prevents tsc from generating .js files (acts as type-checker only)
  }
}
```
