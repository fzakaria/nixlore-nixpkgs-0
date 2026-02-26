From: "Noir01" <Noir01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 17:12:31 +0000
Message-ID: <494221.c3967990234@nixpkgs.nixlore.dev>
In-Reply-To: <494221@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#issuecomment-3967990234
X-GitHub-Login: Noir01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, OpenCilk won't be upstreamed. It's a maintained fork of LLVM out of MIT's Supertech Research Group that adds Tapir IR instructions for task-parallel support. This means it cannot use stock LLVM.

That said, I think the maintenance burden here is fairly low:
- The changes to shared LLVM files are minimal backwards-compatible guards (a `? passthru check` and conditional LICENSE copying). They add 0 work for the existing LLVM maintainers.
- The OpenCilk-specific code is self-contained: three new files and `isOpenCilk` conditionals in the existing packaging.
- OpenCilk is currently quite actively developed, but if it ever stops being maintained, removing it would be straightforward: delete the new files and the `isOpenCilk` code paths. No shared infrastructure depends on it.

I'm also happy to be listed as maintainer for this package if that helps.
