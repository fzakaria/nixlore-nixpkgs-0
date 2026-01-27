From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Tue, 27 Jan 2026 20:05:43 +0000
Message-ID: <484275.c3807284515@nixpkgs.nixlore.dev>
In-Reply-To: <484275@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#issuecomment-3807284515
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484275`
Commit: `ab1565e2c95a5838062c9e0a8ecae67262670420`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 4 packages built:

- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---

Error logs: `aarch64-darwin`

python313Packages.fastmcp
<pre>tests/test_mcp_config.py:294
  /nix/var/nix/builds/nix-build-python3.13-fastmcp-2.14.4.drv-0/b/source/tests/test_mcp_config.py:294: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(5)

tests/test_mcp_config.py:639
  /nix/var/nix/builds/nix-build-python3.13-fastmcp-2.14.4.drv-0/b/source/tests/test_mcp_config.py:639: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/deprecated/test_exclude_args.py::test_tool_exclude_args_in_tool_manager
tests/deprecated/test_exclude_args.py::test_tool_exclude_args_without_default_value_raises_error
tests/deprecated/test_exclude_args.py::test_add_tool_method_exclude_args
tests/deprecated/test_exclude_args.py::test_tool_functionality_with_exclude_args
tests/deprecated/test_exclude_args.py::test_exclude_args_with_non_serializable_type
  /nix/store/76c6li82mvmzqfz0fc73g2kfiv7azz70-python3.13-fastmcp-2.14.4/lib/python3.13/site-packages/fastmcp/tools/tool.py:212: DeprecationWarning: The `exclude_args` parameter is deprecated as of FastMCP 2.14. Use dependency injection with `Depends()` instead for better lifecycle management. See https://gofastmcp.com/servers/dependencies for examples.
    return FunctionTool.from_function(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/proxy/test_stateful_proxy_client.py::TestStatefulProxyClient::test_stateless_proxy - Failed: DID NOT RAISE &lt;class &#x27;fastmcp.exceptions.ToolError&#x27;&gt;
= 1 failed, 3015 passed, 102 deselected, 12 xfailed, 1 xpassed, 14 warnings in 86.14s (0:01:26) =</pre>
