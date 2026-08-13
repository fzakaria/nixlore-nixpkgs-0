From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: fix missing <cstring> include with glibc 2.42
Date: Thu, 13 Aug 2026 11:56:52 +0000
Message-ID: <552211.c5280069313@nixpkgs.nixlore.dev>
In-Reply-To: <552211@nixpkgs.nixlore.dev>
References: <552211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211#issuecomment-5280069313
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended the commit to update the patch. While running upstream CI pipelines across different distros (Fedora/GCC 16), additional build failures occurred due to missing `<unistd.h>` headers for `getpid()` and `getuid()`.

Added those to the patch as well. Re-verified locally with `nix-build` (both BPF on/off) and `nixpkgs-review` (`1 package built: ananicy-cpp`). Upstream MR [ananicy-cpp!43](https://gitlab.com/ananicy-cpp/ananicy-cpp/-/merge_requests/43) is passing green now.
