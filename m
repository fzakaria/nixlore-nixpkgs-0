From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build timestamp
Date: Wed, 09 Dec 2026 07:29:56 +0000
Message-ID: <599709.c7543767632@nixpkgs.nixlore.dev>
In-Reply-To: <599709@nixpkgs.nixlore.dev>
References: <599709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599709#issuecomment-7543767632
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also minor consideration, particularly for Kernel maintainers: since this relies on SOURCE_DATE_EPOCH, any `src` derivations where the files don't have `mtime` set will end up printing the generic Jan 1, 1980 date. I ran into this with the XanMod kernel, where `mtime` is set to something that results in Jan 1, 1980. Just a minor thing if that's important.

EDIT: Okay my best guess is because XanMod uses `fetchFromGitLab` so the source materializes directly into the store vs. the default kernel grabbing a tarball, which saves the mtime information for `unpackPhase`.
