From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-*: upgrade AWS C libraries to latest versions
Date: Wed, 23 Sep 2026 20:30:22 +0000
Message-ID: <565568.c5802423215@nixpkgs.nixlore.dev>
In-Reply-To: <565568@nixpkgs.nixlore.dev>
References: <565568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565568#issuecomment-5802423215
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for repro-ing - if you agree with my assessment in https://github.com/awslabs/aws-c-common/issues/1274#issuecomment-5802264157 that this test is invalid, let's disable it for now to unblock this update. I was able to do so by adding `test_file_path_read_from_offset_direct_io` to the ignoreTests list.

I'll continue testing - since AWS packages are in the Nix dependency tree, let's make sure Nix and its various flavors (e.g. pkgsMusl.nix, pkgsStatic.nix, pkgsCross.*.nix) are still working. That should be sufficient testing for sending this into staging.
