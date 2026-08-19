From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-ce: bump versions and fix hash generator
Date: Wed, 19 Aug 2026 19:08:28 +0000
Message-ID: <553693.c5346790992@nixpkgs.nixlore.dev>
In-Reply-To: <553693@nixpkgs.nixlore.dev>
References: <553693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553693#issuecomment-5346790992
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks --

1. Yep. `-fsS` and `die` now implemented. A new `gh_status` helps distinguish rate limiting from tag.
2. Now noted in the commit message, with a warning guarding the version number bumps. (Additionally, nothing appears to use graalvm-ce.version to imply a jdk number, so that version number really should be informational only.)
3. I'm mac-laptop-only right now. I tried aarch64-linux in Docker and never got as far as clj-kondo: graalvm-ce's own installCheckPhase hung at jshell. It hung even on the base, so that's my sandbox failing.
4. Yes. Rather than going to the highest version number, it now spits out all matching ones and requires that the script be updated to be more precise.

Optional. Yes, reading tag_name out of the releases/latest response I already have, to only need one API call. I'm skipping the digest because it's not always present on the older builds, so I don't want to depend on this, especially since I don't fully understand it.

Regenerating all the hashes.nix with the new script gives the same output.
