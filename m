From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Thu, 24 Sep 2026 17:55:56 +0000
Message-ID: <565687.c5819334664@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5819334664
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame This PR actually could fix the build also for `aarch64-darwin`, not just `aarch64-linux` and `x86_64-linux`.

Specifically, the error reported in Hydra logs looks like one of the issues I solved while fixing the builds for Linux.

The error is about a not declared `stresep` function, used in meta.c in a macro called `strsep`. This macro is defined only if there isn't `HAVE_STRSEP` variable present. I defined that variable through flags and made it use the existing `strsep` function.

- https://github.com/NixOS/nixpkgs/issues/563742
- https://hydra.nixos.org/build/345307973
- https://hydra.nixos.org/log/nyimrvcnxfbfg5im90wisgjk80snjnnq-make-netbsd-9.2.drv
