From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: pin EGL/GTK to X11 to fix Wayland startup segfault
Date: Thu, 09 Jul 2026 21:44:05 +0000
Message-ID: <540103.r4666869204@nixpkgs.nixlore.dev>
In-Reply-To: <540103@nixpkgs.nixlore.dev>
References: <540103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540103#pullrequestreview-4666869204
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The wfica EGL/Wayland crash itself is real, but the PR overstates it as affecting every Wayland user (I run Hyprland/Mesa and don't hit it), so the "any Wayland + Mesa user is exposed" framing in the issue/PR needs softening. More importantly, the fix isn't scoped to wfica: it forces the entire application suite onto X11/XWayland. See inline comment for the specific fix needed.
