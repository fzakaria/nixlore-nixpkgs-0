From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: strip llvm IR LTO debuginfo
Date: Sat, 18 Jul 2026 04:44:51 +0000
Message-ID: <539444.c5009945117@nixpkgs.nixlore.dev>
In-Reply-To: <539444@nixpkgs.nixlore.dev>
References: <539444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539444#issuecomment-5009945117
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand. Ideally, this stripping is done by `llvm` project itself, but their tooling is not there, and if we want to clean up these bloat references, we have to juggle multiple tools SOMEWHERE.

This change is a bit misplaced and I'm not entirely happy about putting it here though. Ideally, we extend our stripping hook to support stripping debuginfo from packed IR, but it's a scope creep in the following ways:

1. We would then have to deal with the fact that stripping hook is tightly coupled with objcopy CLI options. (The hook flags input is directly passed to the tool without a layer of abstraction.)
2. We would then have to deal with different "kinds" of LTO archives. (thin vs full require different flags to retain metadata.)

On the other hand, moving this fixup into the strip hook (or elsewhere) would offload the burden from innocent `cpython` maintainers to where it arguably belongs - compilers / stdenv folks. **I guess I'll have to go there.**
