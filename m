From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Tue, 29 Jul 2025 07:54:10 +0000
Message-ID: <428733.rc2238875699@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2238875699
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -73,7 +81,15 @@ buildPythonPackage rec {
> [...]
> -  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTestPaths = [
> +    # RuntimeError: Client failed to connect: Connection close
> +    "tests/client/test_stdio.py"
> +
> +    # assert 0 == 2
> +    # ModuleNotFoundError: No module named 'fastmcp'
> +    "tests/utilities/test_mcp_config.py"

I was able to reproduce the failures on linux too.
However, we should not skip the entire files. Here are the individual tests that need to be skipped:
```
=========================== short test summary info ============================
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_false_starts_new_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_starts_new_session_if_manually_closed - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_if_reentered - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_close_session_and_try_to_use_client_raises_error - RuntimeError: Client failed to connect: Connection closed
FAILED tests/utilities/test_mcp_config.py::test_multi_client - assert 0 == 2
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_logging - fastmcp.exceptions.ToolError: Unknown tool: test_server_log_test
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_elicitation - fastmcp.exceptions.ToolError: Unknown tool: test_server_elicit_test
===== 8 failed, 2027 passed, 1 deselected, 8 xfailed, 2 warnings in 30.27s =====
```
