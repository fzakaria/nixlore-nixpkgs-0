From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Thu, 26 Nov 2026 22:01:10 +0000
Message-ID: <592082.c7204278277@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7204278277
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `librelane` failure in the last nixpkgs-review came from `or-tools` not building with swig 4.5. That is fixed by #592185, which is merged now.

The `manim`/`manim-slides`/`git-sim` failures on aarch64-darwin are unrelated to cloup: manim's `versionCheckPhase` runs `manim --version` with an empty environment and fails in `Path.home()` (`RuntimeError: Could not determine home directory`), before cloup is involved. On Linux they build fine.
