From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Mon, 01 Jun 2026 05:12:25 +0000
Message-ID: <526224.c4589734736@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224#issuecomment-4589734736
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This isn't a nixpkgs issue. But the deadlock is easily reproducible on MacOS:
  - reproducible with any version of podman-desktop I tested (but let's say you use latest)
  - start the app
  - (quick) reproduction click twice on a tray icon
  - (slow) just let the app sit for ~1-4h and it will reach the deadlock
2. I'll report on the upstream; but similar reports already exist, and have been ignored for months (if not years).
3. I understand, and I agree. This was just a way for me to have `podman-desktop` and to get rid of the deadlock - I can live without the tray icon.
4. Side-note => That's what patch does - it disables the tray icon so it doesn't deadlock/crash/OOMs; 

--

While preparing a response to you, I've actually found this in the upstream:
- https://github.com/podman-desktop/podman-desktop/pull/17491
So the "fix" will land in `1.28` 🎉 Given that info, anyone that has similar issue on nix will stumble on our discussion, so they'll know a temporary workaround.

Do you see any benefit in dropping the patch, and keeping the other two commits: `c446a5d5d963ed3d9be0134181922619e4ad6603` & `edee2fce1d44ddfdbc78337243b96254eb3405f6`. Or should I drop the PR altogether? @booxter
