From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Thu, 23 Jul 2026 11:40:58 +0000
Message-ID: <531637.c5057964427@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-5057964427
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of Claude Fable 5 I figured this out, I'll just quote the new `bazel-downloader.cfg`:

> ```
> # rules_go's go_sdk module extension (via rules_android) downloads the unpinned, mutable Go release 
> # feed https://go.dev/dl/?mode=json&include=all every time it is evaluated, to look up SDK archive hashes.
> # Bazel 8 stores this checksum-less download in the repository cache, so the repo cache
> # FOD hash broke whenever a new Go version/RC was published. The build never actually
> # uses a Go SDK, and rules_go explicitly tolerates this download failing (it has a fallback for network-less
> # builds), so we block the hosts entirely.
> #
> # Once intellij-community updates to Bazel 9, we can evaluate removing this file again, as then module extension 
> # "facts" are a thing (info is stored in the lockfile), rules_go already uses those, but since Bazel 8.4 doesn't
> # know what to do with it, the hashes aren't in the lockfile with Bazel 8.
> block go.dev
> block golang.google.cn
> ```

The go SDK seems to be entirely unused (probably only relevant for Android Studio? not sure), so even without the built-in fallback this would probably be fine (though then we would have to patch the entirety of rules_go out somehow... so good thing we don't have to).

Now I'm not 100% sure if we can actually remove these blocks with Bazel 9, it's possible the build would just fail with a hash-mismatch on the Bazel side (which might trigger the fallback though... so maybe it works). As far as I understand the "facts" are also never "recalculated" when refreshing the lockfile, so that's good at least.

I also re-added my code to actually refresh the lockfile. This makes sure we actually do validate the hashes from the lockfile and would make everything mentioned above even work with Bazel 9. It probably also has the chance to fix similar issues should they arise. Downside is that we have two FOD hashes but the updater also takes care of that.

We should still wait a few days to see if there isn't anything else that causes the hash to change.

Bottom line is still that this entire build stack is extremely complex and it will probably be maintainer-intensive to make sure it keeps running :man_shrugging: - I'll also NOT update to the latest builds in this PR. Let's please update to the versions 2026.1 for now and then I'll follow up with another update once this is merged.
