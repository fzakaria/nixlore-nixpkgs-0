From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Tue, 30 Jun 2026 18:16:47 +0000
Message-ID: <530314.rc3500961215@nixpkgs.nixlore.dev>
In-Reply-To: <530314.patch.f9ded06725fe@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev> <530314.patch.f9ded06725fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#discussion_r3500961215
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

Would be good to clean this up a little. Moving the comment outside the code block, using `popd`/`pushd` instead of `cd` and avoiding the `./executable` pattern in favour of `command` would all be welcome improvements.
