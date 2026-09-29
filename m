From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Tue, 29 Sep 2026 14:37:24 +0000
Message-ID: <565687.c5892463375@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5892463375
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this PR because I saw this package `netbsd.make` failing in Hydra (in linked tracking issues, to be exact)

> Why do we need netbsd make on linux even?

BSD Make has its own quirks and sometimes a bit different syntax from GNU Make. Also, there are multiple NetBSD, FreeBSD, and OpenBSD packages.

I think it doesn't make much sense to mark just Make incompatible with Linux, but rather the whole package set, if we were to limit the platforms. I think such step would deserve a bigger discussion than just in a single PR.

Even if it might not make much sense to use on Linux, it might have some value on macOS/Darwin.

Note that this PR fixes broken build also for `aarch64-darwin`, see the nixpkgs-review message.
