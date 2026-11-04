From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm: fix native-image segfault from patchelf rpath rewrite
Date: Wed, 04 Nov 2026 05:39:08 +0000
Message-ID: <578694.r5763545086@nixpkgs.nixlore.dev>
In-Reply-To: <578694@nixpkgs.nixlore.dev>
References: <578694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578694#pullrequestreview-5763545086
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested at 9c8ceb0 on x86_64-linux. Both of these build and pass the install check:

- `graalvmPackages.graalvm-oracle` (25)
- Oracle GraalVM 21.0.12.1 built with `buildGraalvm` (which I currently build
  with `doInstallCheck = false` because of the segfault)

Confirmed both segfault in the `native-image` AOT step at the base commit 63e62b4.

This PR changes `buildGraalvm`, which `graalvmPackages.graalvm-ce` also uses, so I also checked that. It builds and passes the install check fine as well.

Non-blocking inline nit.

> Commands and reasoning assisted by Claude Code (Opus 5.5). I ran the tests and wrote the entire review myself.

Reviewed-by: luvvlyjude <luvvlyjude@users.noreply.github.com>
