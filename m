From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 12:28:52 +0000
Message-ID: <478575.rc2678616775@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678616775
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
> @@ -1,57 +1,57 @@
> [...]
> +        runHook postInstall
> +      '';
> +
> +      nativeBuildInputs = [ undmg ] ++ nativeBuildInputs;
> +
> +      sourceRoot = ".";
> +
> +      meta = (lib.optionalAttrs (args ? meta) args.meta) // {

No need for `optionalAttrs` here:

```suggestion
      meta = args.meta or { } // {
```
