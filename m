From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 10 Nov 2026 23:36:20 +0000
Message-ID: <575385.rc4531936136@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4309415918@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4309415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4531936136
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -1,104 +1,129 @@
> [...]
> +      --replace-fail 'dynamic = ["version"]' "version = \"${finalAttrs.version}\""
> +  '';
> +
> +  build-system = [ setuptools_80 ]; # requires `packaging`
> +
> +  dependencies = [
> +    choreographer
> +    chromium

Darwin build result: `choreographer` fails in testing with `ChannelCloseError: Executor is closed` during `browser.sendCommand`

```sh
python3.14-choreographer> FAILED tests/test_process.py::test_context[headless-enable_sandbox-enable_gpu-enable_extensions] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_context[headless-enable_sandbox-enable_gpu-] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_context[headless-enable_sandbox--enable_extensions] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_context[headless-enable_sandbox--] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_no_context[headless-enable_sandbox-enable_gpu-enable_extensions] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_no_context[headless-enable_sandbox-enable_gpu-] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_no_context[headless-enable_sandbox--enable_extensions] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
python3.14-choreographer> FAILED tests/test_process.py::test_no_context[headless-enable_sandbox--] - choreographer.channels._errors.ChannelClosedError: Executor is closed.
```
