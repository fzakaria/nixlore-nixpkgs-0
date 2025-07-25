From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: improve accuracy of moveToOutput
Date: Fri, 25 Jul 2025 15:21:15 +0000
Message-ID: <428317.rc2231407569@nixpkgs.nixlore.dev>
In-Reply-To: <428317.patch.179b0cfef150@nixpkgs.nixlore.dev>
References: <428317@nixpkgs.nixlore.dev> <428317.patch.179b0cfef150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428317#discussion_r2231407569
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -157,8 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
>          ]
>          ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform ucx) [
>            "shmem"
> -        ]
> -        ++ lib.optionals stdenv.hostPlatform.isLinux [

So this conditional removal _is_ explained in the commit message to my understanding, but TBH I don't understand why is it important for you to count on this `moveToOutput` behavior which is not documented as far as I know, is not intuitive, and hence may potentially change in the future.
