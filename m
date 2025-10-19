From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: various improvements
Date: Sun, 19 Oct 2025 00:04:45 +0000
Message-ID: <451781.c3419076713@nixpkgs.nixlore.dev>
In-Reply-To: <451781@nixpkgs.nixlore.dev>
References: <451781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451781#issuecomment-3419076713
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed an issue where bcache-tools wouldn't build because the udevCheckHook failed. udevCheckHook depends on systemdMinimal and bcache-tools uses the kmod builtin from udev (which is only compiled into systemd when `withKmod = true`). Thus we currently cannot exclude kmod from systemdMinimal.

We should probably change the udevCheckHook to use a full systemd and just exclude the check from bcache-tools (otherwise we have an infinite recursion).

This is another classic instance where build-time checks make managing dependencies more difficult than it should be. One more reason to finally exclude the check phases from the "normal" derivation and build them as separate derivations.
