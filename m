From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 14 Nov 2026 21:06:52 +0000
Message-ID: <578265.rc4575649676@nixpkgs.nixlore.dev>
In-Reply-To: <578265.rc4433210725@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev> <578265.rc4433210725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#discussion_r4575649676
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
> @@ -73,10 +80,19 @@ buildPythonPackage (finalAttrs: {
> [...]
>      "test_upload"
> +
> +    # AttributeError: 'CallToolResult' object has no attribute 'structuredContent'
> +    # (mcp>=2 renamed the field to `structured_content`)
> +    "test_prepare_tool_result_delivers_into_call_tool_result_models"
> +
> +    # ModuleNotFoundError: No module named 'langchain_core'
> +    "test_langchain_privacy_mode_sends_no_content_or_exception_event"

@GaetanLepage adding langchain-core does fix this test
