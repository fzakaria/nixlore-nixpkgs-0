From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Thu, 15 Jan 2026 15:29:47 +0000
Message-ID: <480392.c3755422921@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3755422921
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Move python3Packages.wrapPython from nativeBuildInputs to buildInputs. This ensures wrapPythonPrograms uses the host platform's Python interpreter and shell when creating wrapper scripts.
> 
> Are we sure this is the right fix? `patch-shebangs.sh` for example is in native, but is cross aware and will use PATH vs HOST_PATH appropriately.

Not 100% sure, but I'm also not sure that saying "`patch-shebangs.sh` is in native" is correct - it is a setup hook part of `stdenv`. I was also considering using other substitutions in `wrapPython`'s `wrap.sh` script, but I'm not sure how to do that. I'm open to suggestions of course.
