From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Mon, 01 Jun 2026 12:29:55 +0000
Message-ID: <526277.c4592580593@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4592580593
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-thought the test coverage and removed the `strings`-based executable inspection. Thanks for the feedback @K900!

The test coverage is now structured as:

1. Verify that the expected `qtWrapperArgs` array is produced by `wrapQtAppsHook`
2. Verify runtime behaviour: the wrapped program observes the expected effects
   - (working directory, environment variables such as `QT_PLUGIN_PATH`, and injected wrapper arguments)
3. Build both cases with `__structuredAttrs = true` and `false`

This preserves coverage of both the hook's argument handling and its effect on the final wrapped executable, without relying on inspecting the generated binary wrapper.

The patches to `wrapQtAppsHook` itself are unchanged; only the test strategy has been simplified.
