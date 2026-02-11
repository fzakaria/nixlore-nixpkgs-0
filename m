From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 14:43:07 +0000
Message-ID: <489390.rc2793683809@nixpkgs.nixlore.dev>
In-Reply-To: <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r2793683809
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  combinePackages = dotnetCorePackages.combinePackages [
> +    sdk_8_0
> +    sdk_9_0
> +  ];
> +
> +  version = "2.2";
> +in
> +buildDotnetModule {

```suggestion
buildDotnetModule (finalAttrs: {
```
To be able to use `version` without `let ... in ...`
You can then use `${finalAttrs.version}`
