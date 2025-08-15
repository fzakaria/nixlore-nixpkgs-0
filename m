From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Fri, 15 Aug 2025 14:28:44 +0000
Message-ID: <429745.c3191637613@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3191637613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `buildPackages` uses libstdc++, then it's correct for the Rust compiler to link against it, right? Is this the problem where Rust can't distinguish between a build and host platform with the same target triple, or something else? It probably makes sense for `pkgsLLVM` to arrange for its `buildPackages` to use libc++, if it's intended to provide a "native" experience.
