From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 31 Oct 2026 22:51:31 +0000
Message-ID: <578265.rc4433590317@nixpkgs.nixlore.dev>
In-Reply-To: <578265.rc4433212751@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev> <578265.rc4433212751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#discussion_r4433590317
X-GitHub-Login: sarahec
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

@connor-grady yeah, `nixpkgs-review` often reveals race conditions due to the load it generates. We identify such tests empirically and/or when Hydra fails.

Gaetan's right to make this change without documentation -- it's routine.
