From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: restart units that see a stale /etc when using etc-overlay
Date: Thu, 27 Aug 2026 20:59:36 +0000
Message-ID: <556436.c5445154077@nixpkgs.nixlore.dev>
In-Reply-To: <556436@nixpkgs.nixlore.dev>
References: <556436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556436#issuecomment-5445154077
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to wrap my head around this, does this only change things if you had a ns that bind-mounted something to /etc in its ns?

It restarts units that:
1. have a running main process
2. have an /etc that's different from the /etc in the host mount namespace after activation (usually only possible with etc-overlay)
3. have the /etc from the host mount namespace (after activation) sitting beneath their /etc

This situation happens for services with their own mount namespace that have mounts (bind or otherwise) inside /etc that are local to their mount namespace (so not inherited from the host mount namespace).
In that exact situation, the kernel skips the unmount propagation into the namespace, because it's not very clear what it would otherwise do with those namespace-local submounts.
