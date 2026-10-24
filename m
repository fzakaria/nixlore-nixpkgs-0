From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: 1.19.24 -> 1.19.28
Date: Sat, 24 Oct 2026 16:30:37 +0000
Message-ID: <568190.c6386679238@nixpkgs.nixlore.dev>
In-Reply-To: <568190@nixpkgs.nixlore.dev>
References: <568190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568190#issuecomment-6386679238
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz I found the reason for the versionCheckHook flakiness: the wesnoth binary tries to save its output to a log file, and depending on the build environment this prevents versionCheckHook from checking the version reliably.

I experimented with using the `WESNOTH_NO_LOG_FILE` environment variable and while that does work on Linux, it still crashes on Darwin. Plus, the implementation ends up being much longer than just using the server binary instead, so I'd like to get your opinion before investigating further.
