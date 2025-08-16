From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: propagate `libxml2`
Date: Sat, 16 Aug 2025 02:36:20 +0000
Message-ID: <431240.c3193275596@nixpkgs.nixlore.dev>
In-Reply-To: <431240@nixpkgs.nixlore.dev>
References: <431240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431240#issuecomment-3193275596
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think this is probably the wrong thing: it only matters when using static LLVM libraries in a non‐`pkgsStatic` context, and in that case of course you need to pull in more libraries than you otherwise would. I’ve amended https://github.com/NixOS/nixpkgs/pull/430774 appropriately, but I haven’t bootstrapped the rest of the package set yet to see if things linking against LLVM as a dynamic library cause any issues. What do you think?
