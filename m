From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Wed, 10 Sep 2025 04:25:09 +0000
Message-ID: <431820.c3273272521@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3273272521
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@greg-hellings](https://github.com/greg-hellings) I wrote down some advantages. Do you not see what I wrote? You can think those are bad advantages, and that they are not worth it — that's fine. But your comment above makes it sound like you didn't even read what I wrote — that you're still waiting for me to provide any rationale at all — not that you disagree with the argument I did in fact make. That's frustrating.
> 

I apologize. Re-reading through the thread, the one benefit I see you calling out is trying to avoid special cases in the build scripts. That's a goal I can agree with.

The whole rest of the thread is people talking all about the special cases that will be needed for this one target (Windows) if we buck the trend that MinGW has chosen as its implementation. Post install moves, tracking the original position for symlinks back into place, wrapping the binaries, modifying the PATH value to satisfy that, and patching every LoadLibrary call are all special cases that would affect every package.

With leaving the status quo, only those packages which already are special cases (e.g. zlib not using any standard build tooling, but hand rolling things) need to worry about the uniqueness of the MinGW target. Zlib, as a unique thing, already cares about the vagaries of Linux hosts, Darwin hosts, and Windows hosts anyway, needing to target a different build script and patches for each one.

The proposal to modify everything that comes out of the build scripts introduces far more special cases than leaving the packages where MinGW and Windows expect them to be.

If I've missed other benefits listed, I apologize again.
