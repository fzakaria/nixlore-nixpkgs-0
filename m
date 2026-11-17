From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Tue, 17 Nov 2026 13:29:39 +0000
Message-ID: <456982.rc4600236031@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4597475315@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4597475315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4600236031
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "NTFS/FAT parser for digital forensics & incident response";
> +    # vsc_mount requires llfuse, which has been removed from nixpkgs as it
> +    # depends on the unmaintained fuse2. Shadow copy mounting is unavailable.
> +    homepage = "https://github.com/msuhanov/dfir_ntfs";

This package consists of three main tools/libraries. One of them is broken, since llfuse was recently dropped from nixpkgs and there is no drop-in replacement.
The other two tools/libraries are unaffected.

It seems like upstream could replace llfuse with pyfuse3 somewhat easily.
I would need to create an issue at upstream to fix this, but merging this to nixpkgs first seems to be the best order of operations to me.

I agree with this not being the correct place for the comment. So I've put it into the PR description.
