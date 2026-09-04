From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Fri, 04 Sep 2026 04:32:10 +0000
Message-ID: <544808.c5535683603@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5535683603
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> given I https://github.com/NixOS/nixpkgs/pull/550556#issuecomment-5480470355 that neither the code comment nor the commit message are LLM-generated.

The reply in question:

> @supermarin Fair enough. I tend to be thorough in both code comments and commit messages, particularly when subtle system effects can lull you into a false sense of security. I guess that's less common than I realized, given you're not the first person to assume a detailed message was bot-generated. But, I don't like attaching my name to text I didn't write. And I don't like how LLM-generated messages do hard-wrapping of commit messages.

I apologize if my comments and code review sounded accusatory. I have misread your reply and understood that it was LLM generated (commit body pasted below for context).

commit body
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
I have advocated for your PR to get in, reached out in Matrix a couple of times and tried to get @nekowinston attention on this. The commit body stretches out to 689 cols and I think asking to tidy it up is not completely unreasonable.

I'm also sorry that your first nixpkgs contribution went this way.
It usually moves much faster, and there's [Discourse](https://discourse.nixos.org/) and #review-requests:nixos.org on [matrix](https://matrix.to/#/#space:nixos.org) that are both pretty active channels if you get stuck like this.

I encourage you to reopen the PR and get this in.
If you give it another shot and [add yourself as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fa/fastmail-desktop/package.nix#L25) things will move fast for subsequent updates.

I wouldn't waste any more time keeping your PR up to date with Fastmail releases until you get a response from @nekowinston or someone else from nixpkgs with an action item and a path moving forward. Then a version bump should be a pretty fast follow up.

In any case thank you for working on this and providing a great fix for the issue.
