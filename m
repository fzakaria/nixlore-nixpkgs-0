From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Wed, 13 Aug 2025 22:20:08 +0000
Message-ID: <433242.c3186013627@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3186013627
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the git workaround patch, duckstation doesn't require the git variables to be filled in and the only obvious change is that the window title and about dialog don't include the revision.

This allows for removing the `deepClone` argument and putting all the git related determinism issues to rest.

### New Changes:

Added Darwin build (migrated from the earlier `duckstation-bin` package that was removed in tandem with `duckstation`) which uses the macos release from GitHub releases. Tested on M1 MBA and application launches correctly.

Added an update script which updates duckstation and all corresponding vendored subpackages.
