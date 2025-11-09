From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 21:12:29 +0000
Message-ID: <458241.rc2508328306@nixpkgs.nixlore.dev>
In-Reply-To: <458241.rc2508325618@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.rc2508325618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2508328306
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -79,8 +99,11 @@ buildPythonPackage rec {
> [...]
>      # test accesses network
>      "tests/unittest/test_smoke.py::test_async"
> +    # Hangs the build (possibly forever) under websockets > 12
> +    # https://github.com/lexiforest/curl_cffi/issues/657
> +    "tests/unittest/test_websockets.py/test_websocket"
>      # Runs out of memory while testing
> -    "tests/unittest/test_websockets.py"
> +    "tests/unittest/test_websockets.py/test_receive_large_messages_run_forever"

Same mistake. Also fixed and tested with nix-build.
