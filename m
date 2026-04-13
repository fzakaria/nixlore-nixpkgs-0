From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: fix missing builtin directory
Date: Mon, 13 Apr 2026 10:37:43 +0000
Message-ID: <509482.rc3072390820@nixpkgs.nixlore.dev>
In-Reply-To: <509482.patch.59a6f24fdbe0@nixpkgs.nixlore.dev>
References: <509482@nixpkgs.nixlore.dev> <509482.patch.59a6f24fdbe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509482#discussion_r3072390820
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
> @@ -39,7 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preInstall
>  
>      install -Dm755 ols odinfmt -t $out/bin/
> -    wrapProgram $out/bin/ols --set-default ODIN_ROOT ${odin}/share
> +    wrapProgram $out/bin/ols --set-default ODIN_ROOT ${odin}/share \

can you put the ODIN_ROOT also on a new line?

I find something like this easier to read:

```
wrapProgram $out/bin/ols \
  --set-default ODIN_ROOT "${odin}/share" \
  --set-default OLS_BUILTIN_FOLDER "${odin}/share/base/builtin"
```
