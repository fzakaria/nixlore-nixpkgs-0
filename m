From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 15:33:28 +0000
Message-ID: <475746.c3835916950@nixpkgs.nixlore.dev>
In-Reply-To: <475746@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#issuecomment-3835916950
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Modifying the list file_dependencies inside a loop iterating through the list seems potentially dangerous. If you want to go that way, then changing the loop to one that loops over indexes (and checks the length each iteration) would be a lot less likely to cause issues.

I checked that this is safe because I only append to this list, but this will likely need refactoring anyway to resolve the other issues.

> I am reluctant to add that feature, because suddenly we need to walk the transitive closure of our libraries, which may be much slower.

I can think of two other options:
* Patch libraries to always `dlopen()` with absolute paths, but this was tried before (https://github.com/NixOS/nixpkgs/issues/24844, https://github.com/NixOS/patchelf/pull/357, see also https://github.com/NixOS/nixpkgs/issues/481620). Maybe I should try to solve the problems with that instead?
* Propagate `.note.dlopen` the other direction (toward the executable). If library A has DT_NEEDED on library B with `.note.dlopen`, merge library B's `.note.dlopen` section into library A. Then we only need to look at one layer of dependencies, as long as we process the DSOs within a derivation in dependency order.

> It is also unclear to me how to handle transitive library locations. Do musl users need to provide transitive --libs, or could we somehow extract the RPATH of dependencies to resolve their own .note.dlopen entries.

When this script runs, the entire dependency closure is available on disk (except for the weird possible case where there's a `.note.dlopen` reference for a plugin that hasn't been built yet), so yes, we can walk the ELF objects to resolve everything, like `ld.so` would.
