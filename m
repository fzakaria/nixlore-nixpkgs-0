From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Fri, 02 Oct 2026 14:59:43 +0000
Message-ID: <559244.c5955162253@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5955162253
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We just need to check and see if any of these files are load bearing for any obvious use case and haven't already been handled by a NixOS module putting it in /etc or something. I think that should be a relatively straightforward analysis, and we shouldn't remove that patch until that's been done.

Nothing that I see in there should be relevant. nvpcrs are currently broken because of upstream anyways so there is no need to handle them. I'll guard them behind a separate flag in a PR that targets master. udev is taken care of now via /etc. Everything else are just random files that are not being used. If we find out they are actually needed, the fix is easy and we can just merge a module fix directly to master without going through staging.

Let's merge this.
