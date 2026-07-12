From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Sun, 12 Jul 2026 11:32:46 +0000
Message-ID: <521117.c4951017363@nixpkgs.nixlore.dev>
In-Reply-To: <521117@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#issuecomment-4951017363
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing stange really, just `mailspring & disown`, browse some emails, send it to the background, and later on it starts leaking memory. I've tried removing the app's data, and still happens.

While browsing upstream, I've noticed this PR which seems to describe the issue you are experiencing: https://github.com/Foundry376/Mailspring/pull/2769

From the commit:
"If the reader end of that pipe has gone away (eg. the terminal or launcher that started Mailspring has exited) the write fails
with EPIPE and — because there's no 'error' listener on the stream — Node throws it synchronously instead of emitting it. When this happens inside our `uncaughtException` handler (which itself logs via console.error), the thrown EPIPE re-enters the same handler, producing an infinite crash loop."

This sounds alot like what happens when you use `disown`, the terminal you used is probably exited and mailspring enters a crashloop, though annoying I've tried to use `mailspring` and then `disown` it but I've still annoyingly been unable to reproduce this crash.
