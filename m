From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 03:07:59 +0000
Message-ID: <581583.c6552691209@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6552691209
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some changes to fix builds with sandbox=true:
- Some had to have tests disabled entirely due to reliance on `/etc/protocols`, which isn't in the sandbox
- Some needed `__darwinAllowLocalNetworking = true;`
- pomodoro needed an environment variable at build-time
- `hof` was removed from this PR due to relying on `/etc/protocols` at `installPhase`-time.

New nixpkgs-review run on the way, this time with sandboxing.
