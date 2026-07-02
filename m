From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Thu, 02 Jul 2026 08:00:31 +0000
Message-ID: <530314.rc3511403858@nixpkgs.nixlore.dev>
In-Reply-To: <530314.rc3500961215@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev> <530314.rc3500961215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#discussion_r3511403858
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
> @@ -66,38 +59,49 @@ stdenv.mkDerivation rec {
> [...]
> +    ./blockstore/blockstore-test
> +    ./blobstore/blobstore-test
> +    ./cryfs/cryfs-test
> +    # skip tests trying to access /dev/fuse
> +    ./fspp/fspp-test '--gtest_filter=' # skip all
> +    ./cryfs-cli/cryfs-cli-test '--gtest_filter=*-CliTest.WorksWithCommasInBasedir:CliTest_IntegrityCheck.*:CliTest_Setup.*:CliTest_Unmount.*:RunningInForeground*'
> +    set +x
> +    cd -

That is a dubious claim at best, but what has been asserted without proof can also be dismissed without proof.
