From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.base64io: fix test_base64io_decode_readlines test
Date: Wed, 23 Sep 2026 21:39:50 +0000
Message-ID: <566228.c5803402338@nixpkgs.nixlore.dev>
In-Reply-To: <566228@nixpkgs.nixlore.dev>
References: <566228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566228#issuecomment-5803402338
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at the package that failed to build (aws-encryption-sdk-cli), it seems like that package has been broken since at least 2026-07-14 based on [hydra logs](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.aws-encryption-sdk-cli.x86_64-linux). Prior to this PR, it was failing because base64io was broken. Now it fails because of its own unit tests. All failing unit tests don't seem to use base64io at all and are failing because of argparse. Therefore, I think that the issues with that package fall out of scope for this PR. I'll still git-bisect to confirm.
