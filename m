From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codegraph: fix node segfault
Date: Tue, 20 Oct 2026 18:47:08 +0000
Message-ID: <576488.rc4328888563@nixpkgs.nixlore.dev>
In-Reply-To: <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
References: <576488@nixpkgs.nixlore.dev> <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576488#discussion_r4328888563
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codegraph/package.nix b/pkgs/by-name/co/codegraph/package.nix
> @@ -65,12 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/lib/codegraph/node \
> -      -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
> -    '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/lib/codegraph/node
> -  '';
> -
>    passthru = {

```suggestion
  passthru = {
    tests.version = pkgs.testers.testVersion { package = finalAttrs.finalPackage; version = "1.6.2"; };
```
