From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:31:22 +0000
Message-ID: <478575.rc2678713509@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678713509
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> -  version,
> -  buildNumber,
> -  wmClass,
> -  product,
> -  productShort ? product,
> -  meta,
> +lib.extendMkDerivation {
> +  constructDrv = mkJetBrainsProductCore;

I don't think we really need a separate binding for `mkJetBrainsProductCore`; instead we could inline the definition directly here:

```nix
constructDrv =
  let
    baseBuilder = if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
  in
  callPackage baseBuilder {
    # ...
```
