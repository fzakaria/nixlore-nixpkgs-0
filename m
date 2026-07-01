From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Wed, 01 Jul 2026 07:31:38 +0000
Message-ID: <530314.rc3504032642@nixpkgs.nixlore.dev>
In-Reply-To: <530314.rc3500961215@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev> <530314.rc3500961215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#discussion_r3504032642
X-GitHub-Login: SigmaSquadron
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

Readability and future maintainability.
