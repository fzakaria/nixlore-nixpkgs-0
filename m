From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix tests on Python 3.13 darwin | refactor
Date: Tue, 09 Jun 2026 22:57:23 +0000
Message-ID: <530123.rc3384360750@nixpkgs.nixlore.dev>
In-Reply-To: <530123.patch.ae8af575ed87@nixpkgs.nixlore.dev>
References: <530123@nixpkgs.nixlore.dev> <530123.patch.ae8af575ed87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530123#discussion_r3384360750
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -223,7 +223,7 @@ buildPythonPackage (finalAttrs: {
>      "test_span_templates_ai_dicts"
>      "test_span_templates_ai_objects"
>    ]
> -  ++ lib.optionals (pythonAtLeast "3.14" && stdenv.hostPlatform.isDarwin) [
> +  ++ lib.optionals (pythonAtLeast "3.13" && stdenv.hostPlatform.isDarwin) [
>      # profiler_id not populated on darwin
>      "test_profile_stops_when_segment_ends"
>      "test_segment_span_has_profiler_id"

The comment says this is a Darwin-only issue (“profiler_id not populated on darwin”), but the condition is also gated on `pythonAtLeast \"3.13\"`. If the issue is truly independent of Python version, the version guard should be removed; if it’s version-specific, the comment should be updated to explain why it starts at Python 3.13 so future maintainers don’t have to infer the rationale.
