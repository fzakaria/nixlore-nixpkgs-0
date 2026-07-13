From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terminal-notifier: refactor
Date: Mon, 13 Jul 2026 18:10:06 +0000
Message-ID: <533878.c4961114012@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878#issuecomment-4961114012
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto the latest master and added `strictDeps = true;`.

Some context on why this has been sitting as a draft: nixpkgs-review surfaced pre-existing Darwin failures in dependents. They are not strictly blockers for this PR, but I wanted to fix them first. I fixed pinchflat in #534989. The remaining one, moonraker, fails because the `python3Packages.dbus-fast` tests fail on Darwin; the fix (#535453) has not been merged yet, and since it targets staging it will take a while to reach master even after it lands.

Since that will take a while, I decided to move this PR forward without waiting for it. I will mark this ready for review after checking the nixpkgs-review results (moonraker is expected to keep failing until #535453 reaches master).
