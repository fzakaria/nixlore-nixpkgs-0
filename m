From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sun, 26 Jul 2026 21:10:45 +0000
Message-ID: <537215.c5085414802@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5085414802
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I'm starting to think that `fhsenv` is the right approach after all. It turns out that Claude Desktop downloaded two managed binaries (`claude` for Claude Code and `uv` for desktop extension runtime) that can't be overridden by `PATH`. It works on my machine because I have `programs.nix-ld.enable = true;`. Using `fhsenv` is simply the more hermetic approach.

Other than that, I also reproduced the most recent build on my machine. LGTM.
