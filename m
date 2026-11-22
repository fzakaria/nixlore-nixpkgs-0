From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.80 -> 1.0.0
Date: Sun, 22 Nov 2026 04:09:04 +0000
Message-ID: <590508.c7074006282@nixpkgs.nixlore.dev>
In-Reply-To: <590508@nixpkgs.nixlore.dev>
References: <590508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590508#issuecomment-7074006282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am dealing a lot with go and for a long time people have used the go (language) directive to pin their go compiler. That is problematic, especially since the toolchain directive was added, because it prevents any go tool from interacting with the code in any meaningful way for no good reason. Patch releases in go newer contain new features and it doesn't matter if any program like adguardhome or gitea is compiled with 1.26.4 or 1.26.3. Upstream's pinning to the patch release just prevents us from packaging the program properly and reacting quickly to (security) updates.

Since the default go compiler is 1.27 now, an update requires at least 3 to 5 days, sometimes a week or more. Since most of those upstreams which pin needlessly are very quick to update, any update to programs releases shortly after a go release are blocked or need to go over staging-next where they take significantly longer and often duplicates are opened.
