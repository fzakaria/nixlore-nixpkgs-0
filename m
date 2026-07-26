From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.3 -> 3.0.0
Date: Sun, 26 Jul 2026 15:11:08 +0000
Message-ID: <545284.rc3652786222@nixpkgs.nixlore.dev>
In-Reply-To: <545284.patch.8af1d64a95d8@nixpkgs.nixlore.dev>
References: <545284@nixpkgs.nixlore.dev> <545284.patch.8af1d64a95d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545284#discussion_r3652786222
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key/package.nix b/pkgs/by-name/ke/key/package.nix
> @@ -91,11 +83,6 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  passthru.tests.version = testers.testVersion {

> The program no longer reports the version in --help so I had to remove the test.

We can use `KeY --show-properties`

```console
$ KeY --show-properties
[17:10:20.653] INFO  Main - The configuration folder is here /home/fgaz/.key/v3.0
[17:10:20.655] INFO  Main - Assertion evaluation is disabled.
[17:10:20.657] INFO  Main - Memory: total 496.0 MB, max 7852.0 MB, free 464.0441589355469 MB
[17:10:20.871] INFO  Main - KeY Version 3.0.0 (internal: unknown)
[...]
```
