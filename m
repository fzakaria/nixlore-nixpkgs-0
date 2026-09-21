From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shuck: init at 0.2.3
Date: Mon, 21 Sep 2026 19:53:56 +0000
Message-ID: <564243.c5766598061@nixpkgs.nixlore.dev>
In-Reply-To: <564243@nixpkgs.nixlore.dev>
References: <564243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564243#issuecomment-5766598061
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the helpful review!

I apologize for roughly dropping the integration tests by adding `--lib`.
I added the suggested `--skip` option only for Darwin. Could you please check it again?

```nix
  checkFlags = lib.optionals stdenv.buildPlatform.isDarwin [
    # Watch-mode test is timing sensitive and fails in the sandbox
    "--skip"
    "check_watch_reruns_when_files_change"
  ];
```

If we see a similar failure on Linux in the future, I will disable it on Linux as well.

In addition, I do not have an `aarch64-darwin` machine and can only test these Darwin fixes on [GitHub Actions runners](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/35645585925/job/106485142586).
If you are interested in maintaining this package, especially for Darwin, you are welcome to be a co-maintainer.
