From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.16.1 -> 2.17.1
Date: Mon, 22 Jun 2026 09:59:05 +0000
Message-ID: <534184.c4767083536@nixpkgs.nixlore.dev>
In-Reply-To: <534184@nixpkgs.nixlore.dev>
References: <534184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534184#issuecomment-4767083536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  mistral-vibe> =================================== FAILURES ===================================
  mistral-vibe> _ TestMCPConnectionPoolIntegration.test_persists_real_subprocess_state_across_calls _
  mistral-vibe> [gw1] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13
  mistral-vibe> 
  mistral-vibe> self = <tests.tools.test_mcp.TestMCPConnectionPoolIntegration object at 0x7fffe5271a90>
  mistral-vibe> tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw1/test_persists_real_subprocess_0')
  mistral-vibe> 
  mistral-vibe>     @pytest.mark.asyncio
  mistral-vibe>     async def test_persists_real_subprocess_state_across_calls(self, tmp_path):
  mistral-vibe>         script = tmp_path / "counter_server.py"
  mistral-vibe>         script.write_text(_COUNTER_SERVER)
  mistral-vibe>         command = [sys.executable, str(script)]
  mistral-vibe>         pool = MCPConnectionPool()
  mistral-vibe>     
  mistral-vibe>         try:
  mistral-vibe> >           r1 = await pool.call_tool(
  mistral-vibe>                 command=command,
  mistral-vibe>                 tool_name="increment",
  mistral-vibe>                 arguments={},
  mistral-vibe>                 startup_timeout_sec=30,
  mistral-vibe>                 tool_timeout_sec=30,
  mistral-vibe>             )
  mistral-vibe> 
  mistral-vibe> /build/source/tests/tools/test_mcp.py:1268:
  mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  mistral-vibe> /build/source/vibe/core/tools/mcp/pool.py:255: in call_tool
  mistral-vibe>     result = await conn.call_tool(tool_name, arguments, call_timeout)
  mistral-vibe>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  mistral-vibe> /build/source/vibe/core/tools/mcp/pool.py:96: in call_tool
  mistral-vibe>     return await future
  mistral-vibe>            ^^^^^^^^^^^^
  mistral-vibe> /build/source/vibe/core/tools/mcp/pool.py:106: in _run
  mistral-vibe>     result = await self._handle(req)
  mistral-vibe>              ^^^^^^^^^^^^^^^^^^^^^^^
  mistral-vibe> /build/source/vibe/core/tools/mcp/pool.py:120: in _handle
  mistral-vibe>     session = await self._ensure_session()
  mistral-vibe>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  mistral-vibe> /build/source/vibe/core/tools/mcp/pool.py:138: in _ensure_session
  mistral-vibe>     session = await enter_stdio_session(
  mistral-vibe> /build/source/vibe/core/tools/mcp/tools.py:393: in enter_stdio_session
  mistral-vibe>     await session.initialize()
  mistral-vibe> /nix/store/2465yqr82qhn4dv7wzjb5f82ilp226sj-python3.13-mcp-1.27.0/lib/python3.13/site-packages/mcp/client/session.py:171: in initialize
  mistral-vibe>     result = await self.send_request(
  mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  mistral-vibe> 
  mistral-vibe> self = <mcp.client.session.ClientSession object at 0x7fffa8895160>
  mistral-vibe> request = ClientRequest(root=InitializeRequest(method='initialize', params=InitializeRequestParams(task=None, meta=None, protocolVersion='2025-11-25', capabilities=ClientCapabilities(experimental=None, sampling=None, elicitation=None, roots=None, tasks=None), clientInfo=Implementation(name='mcp', title=None, version='0.1.0', websiteUrl=None, icons=None))))
  mistral-vibe> result_type = <class 'mcp.types.InitializeResult'>
  mistral-vibe> request_read_timeout_seconds = None, metadata = None, progress_callback = None
  mistral-vibe> 
  mistral-vibe>     async def send_request(
  mistral-vibe>         self,
  mistral-vibe>         request: SendRequestT,
  mistral-vibe>         result_type: type[ReceiveResultT],
  mistral-vibe>         request_read_timeout_seconds: timedelta | None = None,
  mistral-vibe>         metadata: MessageMetadata = None,
  mistral-vibe>         progress_callback: ProgressFnT | None = None,
  mistral-vibe>     ) -> ReceiveResultT:
  mistral-vibe>         """
  mistral-vibe>         Sends a request and wait for a response. Raises an McpError if the
  mistral-vibe>         response contains an error. If a request read timeout is provided, it
  mistral-vibe>         will take precedence over the session read timeout.
  mistral-vibe>     
  mistral-vibe>         Do not use this method to emit notifications! Use send_notification()
  mistral-vibe>         instead.
  mistral-vibe>   /nix/store/dladjklg1gavb3rrcza0nd5m5cx9xiwv-python3.13-textual-8.2.7/lib/python3.13/site-packages/textual/css/stylesheet.py:189: RuntimeWarning: coroutine 'MCPApp._run_refresh' was never awaited
  mistral-vibe>     rules_map[name].append(rule)
  mistral-vibe>   Enable tracemalloc to get traceback where the object was allocated.
  mistral-vibe>   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
  mistral-vibe> 
  mistral-vibe> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  mistral-vibe> ============================= slowest 10 durations =============================
  mistral-vibe> 6.84s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
  mistral-vibe> 6.46s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
  mistral-vibe> 6.12s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
  mistral-vibe> 5.91s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
  mistral-vibe> 4.94s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
  mistral-vibe> 4.76s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
  mistral-vibe> 4.56s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
  mistral-vibe> 4.40s call     tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help
  mistral-vibe> 4.25s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
  mistral-vibe> 4.25s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url_when_help_text_is_clicked
  mistral-vibe> =========================== short test summary info ============================
  mistral-vibe> FAILED tests/tools/test_mcp.py::TestMCPConnectionPoolIntegration::test_persists_real_subprocess_state_across_calls - mcp.shared.exceptions.McpError: Connection closed
  mistral-vibe> FAILED tests/tools/test_mcp.py::TestMCPConnectionPoolIntegration::test_aclose_terminates_real_subprocess - mcp.shared.exceptions.McpError: Connection closed
  mistral-vibe> ======= 2 failed, 4250 passed, 4 skipped, 7 warnings in 83.78s (0:01:23) =======
```
