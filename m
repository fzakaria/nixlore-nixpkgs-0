From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Thu, 04 Jun 2026 19:47:37 +0000
Message-ID: <528074.c4625556678@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4625556678
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How long does this chain take? The issue we've found with trying to do so before is that it can take several hours to build a single rust version, so increasing the bootstrap time, especially when rust is now in the build chains of packages such as git, the kernel, and more, is undesirable. Plus, as others have pointed out, if mrustc falls behind, we risk having to keep around old LLVM versions that are out of support just to build old rustc versions. We'd really like to avoid all these problems.

Plus, if we don't use this by default, what's the point? We'll most likely end up removing it if it's not the default.
