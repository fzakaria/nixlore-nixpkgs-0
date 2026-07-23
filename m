From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Thu, 23 Jul 2026 15:36:26 +0000
Message-ID: <541663.rc3639396676@nixpkgs.nixlore.dev>
In-Reply-To: <541663.rc3639190840@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.rc3639190840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3639396676
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c

The existing tests run makeBinaryWrapper and check the output is exactly the same as the checked in C file. The tests were failing since the reference C files were not updated when is_surrounded_by_sep and set_env_prefix were added.
