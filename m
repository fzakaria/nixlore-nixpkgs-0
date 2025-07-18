From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 18 Jul 2025 16:50:36 +0000
Message-ID: <425607.c3090059542@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3090059542
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added most of the changes suggested, but honestly this'll have to be put on the backburner until Kiro devs give us a simple/reasonable way to get the tarballs/dmg files **with matching versions**. Until then, right now I have a 0.1.0 version for x64 linux, and 0.1.9 for x64/arm darwin. I don't see a way to manually figure out the download links as they include the build timestamp, I'm not going to abuse the endpoint by bruteforcing that.

I whipped up a small script that utilizes dmg2img and apfs-fuse to read the .dmg's, resulting in this:
```
❯ /home/vuks/src/nixpkgs/pkgs/by-name/ki/kiro/update.sh

File: 202507140012-distro-linux-x64.tar.gz
Version: 0.1.0
Hash: sha256-6bbc/HndiN/HUoZyYo9r6Olih2n4/NMyRpxD59z9SH0=

File: 202507162010-Kiro-dmg-darwin-x64.dmg
Version: 0.1.9
Hash: sha256-qpLIZC93AeyBVnEZM8Jf4EOioS/deCJjPS2cCk2q5jo=

File: 202507161958-Kiro-dmg-darwin-arm64.dmg
Version: 0.1.9
Hash: sha256-+QfvhZ+VRnylR0Pj9Vjc43cqcR8lzh0oqAEW9FNTdCk=
```
