From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 22:33:23 +0000
Message-ID: <428733.rc2237973825@nixpkgs.nixlore.dev>
In-Reply-To: <428733.rc2237126687@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.rc2237126687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237973825
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -64,16 +70,22 @@ buildPythonPackage rec {
> [...]
>      # AssertionError: assert 'INFO' == 'DEBUG'
>      "test_temporary_settings"
>    ];
>  
> -  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTestPaths = [
> +    "tests/client/test_stdio.py"
> +    "tests/utilities/test_mcp_config.py"

Just testing without the `disabledTestPaths`, I'm seeing similar fastmcp failures on both Mac and Linux. So the changes in a91ceabca6056d52520afd33fc0c436355e92bab make sense to me to make it build. Kinda interesting, I don't see anything after the "# RuntimeError: Server failed to start after 10 attempts" comment failing anymore on Darwin.

```
       > FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
       > FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_false_starts_new_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
       > FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_starts_new_session_if_manually_closed - RuntimeError: Client failed to connect: Connection closed
       > FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_if_reentered - RuntimeError: Client failed to connect: Connection closed
       > FAILED tests/client/test_stdio.py::TestKeepAlive::test_close_session_and_try_to_use_client_raises_error - RuntimeError: Client failed to connect: Connection closed
       > FAILED tests/utilities/test_mcp_config.py::test_multi_client - assert 0 == 2
       > FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_logging - fastmcp.exceptions.ToolError: Unknown tool: test_server_log_test
       > FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_elicitation - fastmcp.exceptions.ToolError: Unknown tool: test_server_elicit_test
```
