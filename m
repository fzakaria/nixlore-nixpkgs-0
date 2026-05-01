From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potential buffer overflow in ns_sprintrrf TSIG handling path
Date: Fri, 01 May 2026 12:13:34 +0000
Message-ID: <514680.c4359210686@nixpkgs.nixlore.dev>
In-Reply-To: <514680@nixpkgs.nixlore.dev>
References: <514680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514680#issuecomment-4359210686
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're affected since the symbols in question are part of our `libresolv.so.2`. However, as the advisory says, these are functions for debugging only and deprecated, so upstream's expectation is that the usage is pretty low. Also, libresolv itself doesn't use this in normal operation.

This is also evident by the fact that at the time of writing this response, there's a patch series for it (https://inbox.sourceware.org/libc-alpha/cover.1777546194.git.fweimer@redhat.com/), but no further communication.

On glibc's master there's only an advisory today (https://sourceware.org/git/?p=glibc.git;a=shortlog;h=ef2e5453b166b9339fd92b685c10312b423be7eb), no fix.

Not actrionable for now.
