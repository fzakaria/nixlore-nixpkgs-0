From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 04:26:21 +0000
Message-ID: <428733.rc2234643383@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.4a32f944c9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2234643383
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -79,9 +87,11 @@ buildPythonPackage rec {
>      "tests/auth/test_oauth_client.py"
>      "tests/client/test_openapi.py"
>      "tests/client/test_sse.py"
> +    "tests/client/test_stdio.py"
>      "tests/client/test_streamable_http.py"
>      "tests/server/http/test_http_dependencies.py"
>      "tests/server/http/test_http_dependencies.py"
> +    "tests/utilities/test_mcp_config.py"

I'm also seeing these fail on linux too.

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

Maybe want to just move them into a common list?

```diff
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 17a11432cc..3c274c560a 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -81,18 +81,20 @@
     "test_temporary_settings"
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = [
+    "tests/client/test_stdio.py"
+    "tests/utilities/test_mcp_config.py"
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: Server failed to start after 10 attempts
     "tests/auth/providers/test_bearer.py"
     "tests/auth/test_oauth_client.py"
     "tests/client/test_openapi.py"
     "tests/client/test_sse.py"
-    "tests/client/test_stdio.py"
     "tests/client/test_streamable_http.py"
     "tests/server/http/test_http_dependencies.py"
     "tests/server/http/test_http_dependencies.py"
-    "tests/utilities/test_mcp_config.py"
-  ];
+  ]);
 
   __darwinAllowLocalNetworking = true;
 
```
