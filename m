From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: use availability check for systemd
Date: Sun, 11 Jan 2026 20:54:17 +0000
Message-ID: <426101.c3735795767@nixpkgs.nixlore.dev>
In-Reply-To: <426101@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101#issuecomment-3735795767
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to necro, but I ended up here after an extended yak shave and I'm wondering whether it would be just as good to have libcanberra depend unconditionally on the `udev` package, which is defined to be `systemdLibs` if available and `libudev-zero` otherwise. I'm considering a PR for that change and wondering if this `withSystemd` can be removed if I do that, or if it serves some other purpose. From what I can tell, the only actual dependency libcanberra has on anything in systemd is the `libudev.h` import in [`canberra-boot.c`](https://git.0pointer.net/libcanberra.git/tree/src/canberra-boot.c).
