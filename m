From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Wed, 11 Feb 2026 22:27:34 +0000
Message-ID: <483139.rc2795830143@nixpkgs.nixlore.dev>
In-Reply-To: <483139.rc2777429237@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev> <483139.rc2777429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#discussion_r2795830143
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/0001-fix-unneccessary-reloads.patch b/pkgs/by-name/qu/quickshell/0001-fix-unneccessary-reloads.patch
> @@ -0,0 +1,23 @@
> [...]
> ++++ b/src/core/generation.cpp
> +@@ -172,12 +172,18 @@ void EngineGeneration::setWatchingFiles(bool watching) {
> + 		if (this->watcher == nullptr) {
> + 			this->watcher = new QFileSystemWatcher();
> + 
> ++			// note: not using canonicalFilePath() here on purpose,
> ++			//       since the path could be a link to the nix store
> ++			//       and the link might change

I have looked into this a lot.
I've looked at the implementation of how nix checks if paths are sub-paths: https://github.com/NixOS/nix/blob/1a57df347305b85e9e7730971f971badebea52f1/src/libutil/file-system.cc#L181-L189.
For that implementation
`path="/nix/store/../../home/nya/sub-folder", dir="/nix/store"` is false, which is correct 
`path="/home/nya/../../nix/store/sub-folder", dir="/nix/store"` is false, which is **not correct**
`path="/nix/store/.", dir="/nix/store"` is false, which is correct
`path="/nix/store/..", dir="/nix/store"` is false, which is correct
`path="/nix/store/...", dir="/nix/store"` is false, which is **not correct**
I wrote my own implementation which has similar flaws, is less expensive to calculate and also has a different behavior than `isInDir`.
```cpp
bool isSubpath(
    const std::filesystem::path& path,
    const std::filesystem::path& base
) {
    const auto result = std::ranges::mismatch(path, base);
    if (result.in2 != base.end())
        return false;
    if (result.in1 == path.end())
        return false;
    const auto& p = *result.in1;
    return !p.empty() && p != ".." && p != ".";
}
```
E.g.
`path="/home/nya/../../nix/store/sub-folder", base="/nix/store"` is false, which is **not correct**
`path="/nix/store/...", dir="/nix/store"` is true, which is correct

I think the decision if something is a sub-path is not trivial to implement.
To be really sure if something is a sub-path, I think the path needs to be in canonical form (https://pubs.opengroup.org/onlinepubs/9699919799/functions/realpath.html, https://en.cppreference.com/w/cpp/filesystem/canonical.html).
And if we have a symlink like:
/nix/store/symlink -> /home/...
then the canonical path would be /home/... which would not be in the store and therefore not be ignored which is the correct behavior.
But, another example does not work with a symlink like that:
/home/nya/symlink -> /nix/store/...
Then the canonical path would be /nix/store/... which is a sub path of the store, BUT it can not be ignored even though it is a sub-path of the store, so a different solution has to be taken.

Also there can be chains of symbolic links like
/test/example -> /nix/store/abc -> /home/nya/abc -> /nix/store/

I think the cleanest way would be to start path canonicalization like how `canonical` in C++ works, BUT for each symlink it resolves there needs to be a check if the path is in the nix store or not. If any of the links are not in the nix store then the algorithm could break and should be watched (also on IO errors).
Only if all paths for all symlinks are inside the nix store, only then the path could then not be watched.

The initial implementation of mine was just a heuristic, a best-effort,
but that false-positive case (in the sense that the path is ignored even though it should have been watched) is definitely not wanted.

Instead of implementing it by writing a path canonicalization algorithm that checks symlinks, maybe we could just implement checks for the simplest use-cases OR assume that the user probably doesn't have a link like /nix/store/a -> /home/nya/b -> /nix/store/c
which is possible to set up and so it would be a heuristic that has false-positives, but unlikely ones.

What do you think?
