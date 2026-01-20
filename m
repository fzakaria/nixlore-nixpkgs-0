From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Tue, 20 Jan 2026 10:14:21 +0000
Message-ID: <480392.c3772088065@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3772088065
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically I opened this issue to raise your attention to the fact that the packages listed above probably won't be cross compiled correctly. When I did that I thought I found the solution myself, and that is to put `python3Packages.wrapPython` to `buildInputs`. However this turned out to be much more delicate then I thought, thanks to @Artturin that has shed light on this subject. Basically the issue is explained much more concisely in:

- https://github.com/NixOS/nixpkgs/issues/211340

And a workaround for each individual package can be applied as in this commit:

https://github.com/NixOS/nixpkgs/commit/314d9b4fa7989682742bab60c8eab5a71cde088a

Another workaround for each individual package is to use `python3.pkgs` instead of `python3Packages`, but I agree with @Artturin that this is less explicit and hence less preferred.

Since cross compilation is not a top priority of Nixpkgs (but more of a priority to @Artturin & myself), I guess this issue can be closed in favor of the already open #211340 -- in which we can discuss Nixpkgs wide solutions to this problem.
