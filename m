From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: update homepage
Date: Thu, 22 Oct 2026 10:18:25 +0000
Message-ID: <576860.c6338365417@nixpkgs.nixlore.dev>
In-Reply-To: <576860@nixpkgs.nixlore.dev>
References: <576860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576860#issuecomment-6338365417
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the extra ping on a merged PR, @mifi. One issue that may affect LosslessCut:

[Electron 42 reached EOL on October 20](https://releases.electronjs.org/schedule), and the nixpkgs Electron maintainers plan to remove `electron_42` on about Oct. 27 (#576496). The source-built `losslesscut` package currently uses it, and LosslessCut doesn't seem to be compatible with Electron 43 yet. This also matters for upstream's prebuilt releases (which `losslesscut-bin` repackages), since they bundle Electron 42, which no longer receives security fixes.

If a release supporting a newer Electron isn't practical right now, there's no pressure. We can carry a patch in Nixpkgs in the meantime. I'll open an issue in https://github.com/mifi/lossless-cut with details once I have a reproducer.
