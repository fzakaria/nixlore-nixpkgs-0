From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-vp9: init at 0.3.1
Date: Wed, 03 Dec 2025 23:37:43 +0000
Message-ID: <467448.c3609287232@nixpkgs.nixlore.dev>
In-Reply-To: <467448@nixpkgs.nixlore.dev>
References: <467448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467448#issuecomment-3609287232
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the rationale behind packaging the unstable version? Unless there is a specific reason to prefer the newer development state, I'd prefer packaging the last tagged release.

A few reasons:

- upstream generally does not seem to _do_ any tagged releases anymore since Intel tuned down their involvement in it (there was no reaction to https://github.com/OpenVisualCloud/SVT-VP9/issues/171 either); the last tag is five years old at this point
- multiple commits for resolving symbol conflicts with libvpx
- multiple segmentation fault fixes:
  - https://github.com/OpenVisualCloud/SVT-VP9/commit/15bd454a0ce53d1432a4f8a89df08774a26237e3
  - https://github.com/OpenVisualCloud/SVT-VP9/commit/c4a41ee456b5217e6dc423fb1ddcccfb270b271c
- one bug fix for severe artifacts produced in preset 5

Overall it's really just been fixes and the occassional rebase of the ffmpeg patches (which is irrelevant for svt-vp9 itself).
It looks like no new features are developed or planned for svt-vp9, so it makes sense to stick to the latest revs and get the fixes unless there is an unexpected change in maintainership that would reintroduce release management to the project.

Note that from my perspective this is right on the edge of "should we ship this in nixpkgs": it certainly is still useful as the need for (faster than libvpx) vp9 encoding is widespread enough, and at least bugs are still getting fixed by upstream, so it's not a dead project. On the other hand, svt-av1 is where new development has been focusing on for a few years now, so svt-vp9 didn't even receive support for other color formats.
