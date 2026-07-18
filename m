From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Sat, 18 Jul 2026 11:10:05 +0000
Message-ID: <470797.rc3608232306@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r3608232306
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -154,8 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {

```suggestion
enableParallelBuilding = true;

passthru = {
  tests = lib.optionalAttrs (!libsOnly) {
    version = testers.testVersion {
      package = finalAttrs.finalPackage;
    };
  };
};

meta = {
```
Could it make sense to add a small version test
