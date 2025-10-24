From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Fri, 24 Oct 2025 20:36:31 +0000
Message-ID: <454818.c3444835040@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3444835040
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `python3Packages.plotly` failures

### x86_64-linux

```sh
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image_returns_bytes - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_fulljson - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_write_image - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image_kwargs - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_write_image_kwargs - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_image_renderer - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
┃        > FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_bytesio - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
```

See @Pandapip1's comment below

### aarch64-darwin

This looks for `osascript` which isn't accessible for nixpkgs.

```sh
tests/test_plot.py::test_plot[plotly-psnr-rgb] - BrokenPipeError: [Errno 32] Broken pipe
```

~~Disable this test path on Darwin, please.~~ See #455368
