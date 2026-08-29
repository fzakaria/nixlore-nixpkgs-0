From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-builder-vz: kernel crashes and vzvm spins all cores at 100% until killed
Date: Sat, 29 Aug 2026 12:54:56 +0000
Message-ID: <557576.c5462531095@nixpkgs.nixlore.dev>
In-Reply-To: <557576@nixpkgs.nixlore.dev>
References: <557576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557576#issuecomment-5462531095
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure it's oom situation, but I can check the next time it happens. (Though I will need a fix for the issue where the builder closure is destroyed by gc before I can try it again.)

Define "crank up ram". Maybe I should try 16?

But I don't think it's generally safe to crank it up too high since there's no ballooning implemented in vzvm, and Linux tends to keep file system cached in memory, so over time the builder memory use will grow to max size. And I suspect in memory pressure situation the builder may start fighting with host for pages.

---

As a user, I want a guarantee that the builder will not fight my host env. This is why I set a cap on memory in the first place. Even if oom happens, it's more preferable.

The way I see it...

- Builder should work in contained environments.
- Oom shouldn't trigger builder kernel panic.
- And if kernel panics anyway, vzvm should not cook my cores until I reboot the builder.

Is there a bug in vzvm that incorrectly handles unresponsive machine? Maybe a reboot watchdog is needed?
