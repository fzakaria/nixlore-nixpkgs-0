From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Mon, 08 Sep 2025 11:05:56 +0000
Message-ID: <441113.c3265782464@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3265782464
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Response validation failed: response must return the file typing.py from a site package. Response:
> ```
> Response { id: RequestId(I32(2)), result: Some(Object {"range": Object {"end": Object {"character": Number(4), "line": Number(425)}, "start": Object {"character": Number(0), "line": Number(425)}}, "uri": String("file:///private/tmp/nix-build-pyrefly-0.31.1.drv-0/pyrefly_bundled_typeshed/typing.pyi")}), error: None }
> ```

Strange error. Could this be caused by a version difference in one of the dependencies, between what nixpkgs has packaged and what upstream is testing against?

Or maybe the test is simply too rigid? The response seems to be some kinda object that _represents_ (and wraps) the expected file rather than being the file itself.

Have you tested the exe works as expected in normal usage? If so, it may be enough to report the test failure upstream and disable the test here in your package. See https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests
