From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk: fix cross compiling
Date: Sun, 08 Nov 2026 09:25:38 +0000
Message-ID: <583311.r5817353392@nixpkgs.nixlore.dev>
In-Reply-To: <583311@nixpkgs.nixlore.dev>
References: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311#pullrequestreview-5817353392
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff'd the outputs for native `openjdk21` and cross `pkgsCross.aarch64-multiplatform.openjdk21`: the differences look trivial/inconsequential.
- cross: lacks $out/lib/openjdk/lib/libjsvml.so
  jsvml = Java SIMD/vector Math Library: likely not applicable outside of x86_64.
- cross: lacks $out/lib/openjdk/lib/server/{classes.jsa,classes_nocoops.jsa}
  jsa = [Java Shared Archive](https://docs.oracle.com/javase/8/docs/technotes/guides/vm/class-data-sharing.html): i'm thinking this is like a Python .pyc file: somebody very motivated might find a way to build these on cross, but otherwise it's fine, just means slower start time than native.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
