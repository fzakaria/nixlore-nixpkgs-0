From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fritzconnection: fix tests on Darwin
Date: Tue, 04 Nov 2025 16:51:56 +0000
Message-ID: <457962.rc2491295406@nixpkgs.nixlore.dev>
In-Reply-To: <457962.rc2488601997@nixpkgs.nixlore.dev>
References: <457962@nixpkgs.nixlore.dev> <457962.rc2488601997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457962#discussion_r2491295406
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
> @@ -39,8 +40,14 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # Functional tests require network access
>      "fritzconnection/tests/test_functional.py"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Fails on macOS due to local networking restrictions
> +    "fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False]"

OK, those two tests fail frequently but not all of the time.  Here's the code:

```sh
# give socket some time to lose connection:
time.sleep(0.01)
assert fm.is_alive is False
```

and the error is `Assert True == False`. It's anyone's guess if that socket is going to close in 10ms, especially on a heavily-loaded machine.
