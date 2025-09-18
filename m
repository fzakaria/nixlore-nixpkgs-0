From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-device-libs: cmake 4 compat by applying upstream patch
Date: Thu, 18 Sep 2025 15:46:22 +0000
Message-ID: <443947.c3308222996@nixpkgs.nixlore.dev>
In-Reply-To: <443947@nixpkgs.nixlore.dev>
References: <443947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443947#issuecomment-3308222996
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message sounds like they’re only concerned about Windows, and the comment above says:

```
# Required because we need to generate response files on windows for long
# command-lines, but the only way to do this as part of the dependency graph is
# configure_file and we are included from multiple places. To get around this
# we `file(WRITE)` a file with an @variable reference and `configure_file` it.
# FIXME: CMP0053 is removed in CMake 4; refine code relying on this policy.
```

So I’d be inclined to think this is probably fine on Linux, but I agree that double‐checking is a good idea.
