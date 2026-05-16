From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 03:43:39 +0000
Message-ID: <519085.rc3251951694@nixpkgs.nixlore.dev>
In-Reply-To: <519085.rc3251824514@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.rc3251824514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251951694
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -564,7 +566,10 @@ rec {
>      :::
>    */
>    makeSearchPath =
> -    subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
> +    subDir: paths:
> +    concatStringsSep ":" (
> +      concatMap (path: if path != null then [ (path + "/" + subDir) ] else [ ]) paths
> +    );

Tried this. Stats before for hello:
```
  Time (mean ± σ):     376.8 ms ±   9.8 ms    [User: 195.2 ms, System: 84.0 ms]
  Range (min … max):   363.3 ms … 397.8 ms    50 runs
```
And after:
```
  Time (mean ± σ):     377.8 ms ±  10.6 ms    [User: 197.1 ms, System: 80.7 ms]
  Range (min … max):   358.4 ms … 407.6 ms    50 runs
```
I could run again with a larger package or more runs if we really wanted to see a difference, but I don't expect a meaningful one.
