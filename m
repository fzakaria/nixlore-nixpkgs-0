From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Wed, 07 Oct 2026 04:05:54 +0000
Message-ID: <483425.c6030692280@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-6030692280
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is possible there are changes which is not part of version 1.2.3 but will be included in the next version

Possible edge case: tramp.

- Its built-in version (in Emacs 31.1) is either 2.8.2.31.1 or 0 depending on how you check (it's in package--builtin-versions twice...)
- Looking at version control, that version is actually 2.8.2 with a small number of backports.
- The most recent release is 2.8.2.3, which looks like it has a small number of fixes not backported to Emacs 31.1.

(So as long as you treat its "0" builtin version as the correct one and the elpaPackages snapshot isn't too far behind the Emacs release it'll work)

(erc has a similar 5.6.2.31.1 version number, but judging by the last couple of releases they're more likely to go from 5.6.2 (last release) to 5.6.3, so that one should work)
