From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Tue, 20 Oct 2026 16:40:55 +0000
Message-ID: <567218.c6296060731@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-6296060731
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently see this test failure:
```
=================================== FAILURES ===================================
_________________ test_steer_requests_invoked_skill_injection __________________
[gw5] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14

    @pytest.mark.asyncio
    async def test_steer_requests_invoked_skill_injection() -> None:
        app, backend = _blocked_app()
        async with app.run_test() as pilot:
            chat_input = app.query_one(ChatInputContainer)
            chat_input.post_message(ChatInputContainer.Submitted("block queue"))
            assert await _wait_until(pilot, backend.started.is_set)
            chat_input.post_message(ChatInputContainer.Submitted("first queued"))
            await _wait_for_queued(pilot, app, ["first queued"])
    
            calls: list[dict[str, object]] = []
            original = app.app_server.inject_user_context
    
            async def spy(content: str, **kwargs: object) -> list[object]:
                calls.append({"content": content, **kwargs})
                return await original(content, **kwargs)  # type: ignore[arg-type]
    
            app.app_server.inject_user_context = spy  # type: ignore[method-assign]
    
            assert await app._steer_queued_now()
    
            # A steered queued skill must load its body, matching what promotion
            # would do, so the steer requests skill injection.
            assert calls and calls[0]["inject_invoked_skill"] is True
    
            backend.release.set()
>           assert await _wait_until(
                pilot, lambda: not app._agent_job_active() and len(app._queue) == 0
            )
E           assert False

/build/source/tests/cli/textual_ui/test_message_queue_ui.py:1296: AssertionError
------------------------------ Captured log call -------------------------------
DEBUG    vibe:scratchpad.py:21 Scratchpad initialized at /build/pytest-of-nixbld/pytest-0/popen-gw5/scratchpad650/vibe-scratchpad-520dc00e-1
INFO     vibe:manager.py:49 Discovered 2 skill(s) from 0 search path(s)
DEBUG    vibe:terminal_input_filter.py:163 Installed filtering XTerm parser in modules=[]
DEBUG    vibe:server.py:1012 Session created: harness=python session_id=520dc00e-5152-db1c-a7ed-e8371d512235
WARNING  vibe:retry.py:218 Retrying _fetch_response after error attempt=1 delay=0.50s error=ConnectError('[Errno -3] Temporary failure in name resolution')
DEBUG    vibe:_loop.py:3097 Model call starting model=mistral-medium-3.5 provider=mistral messages=2 tools=11 thinking=high
INFO     vibe:logging.py:24 Model call completed model=mistral-medium-3.5 duration_ms=109 prompt_tokens=10 completion_tokens=5 cached_tokens=0
WARNING  vibe:retry.py:218 Retrying _fetch_response after error attempt=2 delay=1.05s error=ConnectError('[Errno -3] Temporary failure in name resolution')
DEBUG    vibe:admin_config.py:98 Managed config fetch failed url=https://chat.mistral.ai/api/v1/code/managed-config error=[Errno -3] Temporary failure in name resolution
WARNING  vibe:_admin_config.py:46 Admin-managed config not applied outcome=fetch_failed error=[Errno -3] Temporary failure in name resolution
```

With:
```
❯ nix flake metadata
[...]
├───nixpkgs-unstable: https://releases.nixos.org/nixos/unstable/nixos-26.11pre1095516.09063bd1f2b3/nixexprs.tar.zst?narHash=sha256-EFOYkCb5ZNtbPx1NInawzi4y/6JRdHia0ag0CbJoMNY%3D (2026-10-17 04:10:52)
[...]
```
