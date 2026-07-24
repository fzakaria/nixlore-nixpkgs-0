From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 3.5.2 -> 4.0.0
Date: Fri, 24 Jul 2026 12:39:54 +0000
Message-ID: <545164.c5069938174@nixpkgs.nixlore.dev>
In-Reply-To: <545164@nixpkgs.nixlore.dev>
References: <545164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545164#issuecomment-5069938174
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added a remote image loading feature during the build phase, it phrase files and attempts to fetch() remote images from it, this bypasses URL matching to prevent network requests during build

log
```
/nix/var/nix/builds/nix-13678-2069117142/source/packages/bruno-app/src/components/ChangelogTab/CHANGELOG.md:1:1
> × Module build failed:
> ╰─▶ × TypeError: fetch failed
> │ at node:internal/deps/undici/undici:15141:13
> │ at processTicksAndRejections (node:internal/process/task_queues:103:5)
> │ at runNextTicks (node:internal/process/task_queues:68:3)
> │ at process.processTimers (node:internal/timers:518:9)

> │ at async ensureCachedImage
(/nix/var/nix/builds/nix-13678-2069117142/source/packages/bruno-app/plugins/remote-images/loader.cjs:59:15)

> │ at async
/nix/var/nix/builds/nix-13678-2069117142/source/packages/bruno-app/plugins/remote-images/loader.cjs:144:35
>
> error Failed to build.
> error Rspack build failed!
