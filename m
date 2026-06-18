From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Thu, 18 Jun 2026 07:33:02 +0000
Message-ID: <532394.c4739220050@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4739220050
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think those files are actually available for download freely, it's just that the links aren't quite stable:

Oh, I didn't go after the links to check the download conditions. Thanks for enlightening me :smile:
 
> So on one hand it is quite large (278'233 bytes uncompressed, 56'408 bytes after `gzip -9`), but on the other hand it's from a closed PR, which does not seems to be a stable enough source for fetching.

Unfortunately, taking the full patch directly from the upstream PR is not quite feasible. It contains patches to the `.github/workflows` which will not apply during the nix build, and also some (unneeded) binary diffs that are not supported by `patch`. The patch would at least need to be applied through `git apply` in a `postUnpack` phase or similar. I just took the changes from commits 1 to 7 in the PR (skipping the github tests and markOop->markWord rename, and removing an additional change to the workflows folder). I didn't modify the patch further to keep it otherwise identical to the source. Some hunks therefore only apply with offsets to the source.

Making the diff a bit smaller and have it apply completely clean on the nix source is possible for sure, but looks like quite the effort. I can't really invest this time right now.
