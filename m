From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: run tests only for linux platform
Date: Sun, 03 May 2026 08:23:30 +0000
Message-ID: <515335.rc3177839745@nixpkgs.nixlore.dev>
In-Reply-To: <515335.r4216070984@nixpkgs.nixlore.dev>
References: <515335@nixpkgs.nixlore.dev> <515335.r4216070984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515335#discussion_r3177839745
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
> @@ -90,7 +90,7 @@ let
>          path:
>          lib.mapAttrs (
>            name: package:
> -          runTest {
> +          runTestOn lib.platforms.linux {

```suggestion
          runTestOn [ "x86_64-linux" "aarch64-linux" ] {
```
Not sure of the exact reasoning but tests generally specify the architectures explicitly (even though AFAIK hydra only runs x86 & aarch64 anyways), grep for `runTestOn` in `all-tests.nix`
