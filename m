From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "emacs: disable native compilation on Darwin"
Date: Wed, 16 Jul 2025 04:23:42 +0000
Message-ID: <425558.rc2209179910@nixpkgs.nixlore.dev>
In-Reply-To: <425558.rc2208586879@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev> <425558.rc2208586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2209179910
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

I have two darwin-aarch64 machines. Only on one of them (the one that caused me to file this PR), when I ran `nix run github:nixos/nixpkgs/a421ac6595024edcfbb1ef950a3712b89161c359#emacs`, `*Async-native-compile-log*` was full of messages like this:
```
dyld[2058]: Library not loaded: /nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib/libgccjit.0.dylib
  Referenced from: <DFCD489A-10BE-390F-B44D-267EF275AE36> /nix/store/4ppinmks1fhxfh4byjr97j08b3gg75sl-emacs-30.1/bin/emacs-30.1
  Reason: tried: '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib/libgccjit.0.dylib' (no such file), '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
```
I removed anything using emacs from my system, then aggressively pruned profile history and GC'd the store until libgccjit and emacs were no longer present in the store.  Then I ran that same `nix run` command again, and the problems went away.

This indicates to me that I had some old libgccjit that still had the problem in my store, but the current one from hydra is OK.

I am not sure whether this means it's OK to close this PR and leave things as is.  I'm not sure that the underlying problem is fundamentally solved, or how it came to be currently solved.
