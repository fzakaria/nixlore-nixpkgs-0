From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.6.0
Date: Mon, 31 Aug 2026 14:42:17 +0000
Message-ID: <550556.c5479979940@nixpkgs.nixlore.dev>
In-Reply-To: <550556@nixpkgs.nixlore.dev>
References: <550556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550556#issuecomment-5479979940
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nirvum yep on the same page regarding the merge. I brought this up in Matrix and Sandro mentioned they want the package maintainer @nekowinston to make the final call on it.

The other PR didn't work at the time I left the comments, this one did.

Thanks for providing more details about the workflow and which steps you took - think that'd be useful in commit body vs what's in there right now.

Both the comment left in code and the commit body look LLM generated, thus I assumed it's vibed:

commit content
```
fastmail-desktop: 1.4.0 -> 1.6.0
Fastmail unpublished the 1.4.0 release, so the previous download URLs now return 404 and the package could no longer be built. The update script was run against the current latest metadata, which points to 1.6.0 for all three platforms, and the new hashes were verified against the published latest-linux.yml, latest-linux-arm64.yml, and latest-mac.yml manifests.

The 1.6.0 AppImages no longer bundle the musl variants of sharp, so the preFixup hook that removed them is no longer needed.

The bundled sharp libraries can also no longer be rewritten with patchelf, which means autoPatchelfHook has to go. Its _init routine lives at file offset 0x25c in libvips-cpp, inside the region patchelf overwrites when it relocates the string table, and the rewritten library segfaults when electron loads it.

Dropping the hook on its own would leave sharp unable to load at all. The libraries find each other through $ORIGIN-relative runpaths and pick up libgcc_s and glibc from electron, but nothing supplies libstdc++: electron does not link it, and while electron's own libstdc++ directory appears in its DT_RUNPATH, the loader does not consult a RUNPATH when resolving the dependencies of a dlopen'd object. Loading sharp therefore failed with "ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file". The failure was quiet, because the app's sharp-shim.js catches it and carries on with image processing disabled, but it also reported the error to Fastmail's Sentry on every launch.

Passing the libstdc++ directory through LD_LIBRARY_PATH in the wrapper resolves the dependency without touching the libraries, so sharp loads and libvips-cpp stays intact.

Assisted-by: opencode-zen/deepseek-v4-flash-free
Assisted-by: Claude Code/claude-opus-5
```
