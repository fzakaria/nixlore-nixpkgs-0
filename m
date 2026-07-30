From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabai: fails to dlopen/load due to missing LC_UUID
Date: Thu, 30 Jul 2026 07:11:37 +0000
Message-ID: <547323.c5127766112@nixpkgs.nixlore.dev>
In-Reply-To: <547323@nixpkgs.nixlore.dev>
References: <547323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547323#issuecomment-5127766112
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest fix is to just drop the `-Wl,-no_uuid`, which restores `LC_UUID` and makes everything work again. But, this means we get a non-deterministic UUID again.

We could resolve the non-determinism by manually rewriting the UUID and re-sign it to achieve determinism, but this requires some more work.

I can make a PR for this, but I feel like it would be best to wait for later, until we have an proper upstream release for yabai for macOS 27.

In the meantime, this can serve as documentation for others who have this issue.

Here is the commit from my config that fixed the issue:

https://github.com/erics118/nixos-config/commit/897822f5c3a1bf40d8dd4dadbfa9f216b5b51a70#diff-4d0990a1fa1f3716fc962f4d48468c2da16bdf13ccdc29a6764064b8376742b1
