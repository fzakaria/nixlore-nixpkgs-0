From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 19:51:42 +0000
Message-ID: <431820.c3169130235@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3169130235
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would ask those of you advocating for moving DLLs into some variation of `lib/` three sets of questions:

1. What is the benefit you see to it? Deviating from a standard should come with a strong benefit. Especially when deviating from that standard will require significant amounts of effort (i.e. I am unaware of any standard way to tell the popular build toolchains to separate `.dll` and `.exe` files the way that they already separate binaries from `.a`, `.so`, and `.dll.a` files). Nix abandoning the standard filesystem hierarchy, for instance, comes with significant benefits in guaranteeing dependencies, allowing multiple versions of a package to be installed at the same time, and so forth. Therefore, that deviation comes with a significant benefit. What benefit does moving a `.dll` file into `$out/lib` or `${!outputLib}/lib` garner? Especially if we are going to symlink the DLL file into the appropriate `bin/` directory immediately afterwards, why does moving the actual file itself matter?

2. How do you anticipate effecting this deviation? To the best of my knowledge it will require everything to be done in a fixupStage or similar post-install hook. How will you decide which DLL files should be moved? Will it be all DLL files, or only those that are under `bin/`? Just in my locally built tree I can find 16 other directories that contain DLL files that are named neither `bin/` nor `lib/`. Are those to be left alone, or are those going to be relocated into `lib/` and then symlinked back to their original home? What if there is a collision in name between two or more files in the same package that the upstream developers put into separate subdirectories in order to pseudo-namespace them that only becomes an issue in this post-processing step?

3. And a question of personal, practical interest: How will the `win-dll-link` be updated to handle the relocated files? Will it still bring the `lib/` copy of the file in addition to its indirect symlink in `bin/`, or will it have both? (Having only the `bin/` copy would be of benefit to me who, like Ross, just automates throwing all the resulting files into a ZIP archive with derefrenced links and it would be a shame to have two copies in the resulting output just because the result was linked twice)
