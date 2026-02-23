From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Mon, 23 Feb 2026 13:19:47 +0000
Message-ID: <489510.c3944750303@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#issuecomment-3944750303
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erooke Thanks for the review! I've updated the package based on your suggestions:

- Added `pytestCheckHook` to `nativeBuildInputs` to run the test suite automatically.
- Removed the explicit `pythonRelaxDepsHook` from `nativeBuildInputs`—it's now auto-added via the `pythonRelaxDeps` attribute.
- Added `pytest-asyncio` and `portpicker` to `checkInputs` as they're required for the upstream tests (async handling and test server port picking).
- Kept the temporary relaxation for `opentelemetry-sdk` until #489017 merges.

Local build succeeds, and all 505 tests pass (with some upstream deprecation warnings, but no failures). Ready for re-review
