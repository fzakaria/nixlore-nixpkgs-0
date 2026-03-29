From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tuya-device-handlers: init at 0.0.10
Date: Sun, 29 Mar 2026 21:25:52 +0000
Message-ID: <502801.c4151122726@nixpkgs.nixlore.dev>
In-Reply-To: <502801@nixpkgs.nixlore.dev>
References: <502801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502801#issuecomment-4151122726
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But doesn't upstream also use 3.14?

Yeah, sorry. The actual problem is that `test_diagnostics.py` in 2026.3.x compares diagnostics snapshots without sorting entities first, so the result depends on async platform setup order. Upstream spotted this while working on https://github.com/home-assistant/core/pull/164728 and fixed it in https://github.com/home-assistant/core/pull/164819 (merged March 5), which sorts entities by `entity_id` before comparison. That fix lands in 2026.4.

> That often happens on point releases. I assume it will be fixed by Home Assistant 2026.4?

Yeah, I'd expect the sdist to catch up with 2026.4.

I updated the comments in tests.nix to reference the upstream PR and note both skips can be dropped with the 2026.4 update.
