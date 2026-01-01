From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Thu, 01 Jan 2026 16:21:59 +0000
Message-ID: <475139.c3703869475@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703869475
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my previous packaging, some test issues have been resolved, so a more detailed checkflag can be set (I do not further check whether these issues still exist):

```nix
  # v0.1.65
  # Permission denied errors
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    "--skip=services::release_checker::tests::"
  ];
```

In addition, it is recommended to use `gitMinimal` instead of `git`, as we do not need the full functionality of git.
