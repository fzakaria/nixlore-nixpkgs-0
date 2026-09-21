From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Mon, 21 Sep 2026 03:20:17 +0000
Message-ID: <535029.c5754944865@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5754944865
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sithlord48's explanation lines up with the test code — `OSXKeyStateTests` is closer to an integration test than a unit test. `fakeKeyDown`/`fakeKeyUp` post real `CGEvent`s to the window server and `pollPressedKeys` reads back live OS key state (hence the `Arch::sleep(.2)` "allow os to realize key state changes" hack, and the follow-up backspace hack to undo the 'a' getting typed into whatever happens to have focus). `OSXClipboardTests` drives the real pasteboard the same way. They want a real login session plus Input Monitoring/Accessibility permission, and they're racy against actual user input — so a headless builder failing them is expected, not a regression in this PR.

My personal recommendation — though the nixpkgs-idiomatic shape of it is your call, @shymega and reviewers, would be to exclude just these two tests on Darwin rather than disabling checks wholesale, e.g. `--exclude-regex "OSX(KeyState|Clipboard)Tests"` on the `ctest` invocation in `checkPhase` under `stdenv.hostPlatform.isDarwin`. That keeps the other 21 tests exercising the portable code, and these two stay enabled wherever a real session exists.

Happy to also look at having upstream mark them with `SKIP_RETURN_CODE` when there's no usable session, but that's a separate change and shouldn't hold this up.
