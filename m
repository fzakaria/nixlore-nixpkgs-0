From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freebsd: bootstrap files built with patchelf 0.19.2 hold a find, sed, tar, and xargs that FreeBSD cannot execute
Date: Sun, 08 Nov 2026 10:06:43 +0000
Message-ID: <584846.c6720162773@nixpkgs.nixlore.dev>
In-Reply-To: <584846@nixpkgs.nixlore.dev>
References: <584846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584846#issuecomment-6720162773
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling it slop is subjective, and it feels like an accusation.  You dismissed the whole report without looking at any of the evidence in it, like the program headers, the build log and the four CI runs that anyone can check.  I disclosed the LLM use like the policy asks, so the content should be judged on its merits.

The short version is that the FreeBSD bootstrap tools were built while patchelf was 0.19.2.  Their find, sed, tar and xargs abort on FreeBSD because patchelf grew the first LOAD segment into the page of the next one, and FreeBSD's loader rejects that.  So every native FreeBSD build dies in its first configurePhase.  patchelf is back at 0.15.2 now, so rebuilding the bootstrap files should fix it.
