From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: ship empty /etc/machine-id placeholder on immutable /etc
Date: Wed, 10 Jun 2026 10:38:26 +0000
Message-ID: <529950.c4669226426@nixpkgs.nixlore.dev>
In-Reply-To: <529950@nixpkgs.nixlore.dev>
References: <529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529950#issuecomment-4669226426
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bunch of context for this in this upstream issue: https://github.com/systemd/systemd/issues/39438

The underlying change mentioned there breaks a couple of setups that do not seem to be supported/intended by upstream (which I gathered from discussions in person after the issue stalled), i.e. any setup that tries to persist **only** the machine-id outside `/etc` via symlink or bind-mount. Breaking in the sense that symlinks are no longer followed (since 258) and a bind-mounted machine-id file doesn't work without changes to upstream units. Same for systemd-firstboo, which also no longer works in such a setup without changes to upstream units. (as mentioned in comments above)

The two explicitly supported options seem to be limited to persisting all of `/etc`, including a _generated_ machine-id, or not persisting a _generated_ machine-id at all.

Anything that does not fit with how upstream expects a system to be set up could break just like the symlink setup did. So I think the correct thing to do would be to find some way to align our and upstream's expectations on this. The linked issue above was an attempt to communicate an actual use case that is not "just" a niche NixOS thing, but could be valuable to other platforms/setups as well (as shown by others that commented there) and then for example simply going back to resolving symlinks again, but with explicit support. Unfortunately the discussion on the issue stalled, but I don't think it's entirely hopeless.
