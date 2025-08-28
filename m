From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Thu, 28 Aug 2025 00:25:56 +0000
Message-ID: <437688.c3230390730@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3230390730
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks to me like it could be either:

- A flaky test.
  In which case it should hopefully be possible to reproduce by running the test suite multiple times (e.g. with `--rebuild`), regardless of the target arch) 
- An actual bug on aarch64-linux that is caught by the test suite.
  In which case running the test suite on aarch64-linux should fail every time. 

Will try to run upstream's CI on `ubuntu-latest-arm`: https://github.com/mrcjkb/fzf-lua/actions/runs/17281945496/job/

It's waiting for a runner and it's very late here, so I will have to come back to this tomorrow after work.
