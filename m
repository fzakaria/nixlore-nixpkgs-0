From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 31 Oct 2026 22:41:38 +0000
Message-ID: <578265.rc4433566446@nixpkgs.nixlore.dev>
In-Reply-To: <578265.rc4433212751@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev> <578265.rc4433212751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#discussion_r4433566446
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
> @@ -73,10 +80,19 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # (mcp>=2 renamed the field to `structured_content`)
> +    "test_prepare_tool_result_delivers_into_call_tool_result_models"
> +
> +    # ModuleNotFoundError: No module named 'langchain_core'
> +    "test_langchain_privacy_mode_sends_no_content_or_exception_event"
> +
> +    # Timing-sensitive: the worker subprocess times out under load
> +    "test_capture_from_worker_thread_wakes_loop_bound_queue"

Built `posthog` from this branch and ran just this test under various loads. Couldn't reproduce before, but actually I just tried it out again and could hit the test error in 1/20 runs under ~8x cpu oversubscription. So we should probably file something upstream.

Looking at [this nixpkgs-review run](https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6228400240), `test_atexit_subprocess_does_not_drain_queued_backlog` might be affected by the same thing.
