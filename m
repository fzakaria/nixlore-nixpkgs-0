From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Tue, 06 Oct 2026 16:26:43 +0000
Message-ID: <548442.c6020706696@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-6020706696
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having not too many cases might pass in terms of different contexts, but the idea that any ecosystem that ever needs to skip the check needs to list it in a mass-rebuild-causing place is to avoid even if the list is currently short (because not everyone has traced the breakage to this check yet).

Especially given the weird interactions it would create with downstream consumers of Nixpkgs, if you need to add exceptions for variables not used in Nixpkgs.

(For the record, I have hit one «meh» case of this where LDFLAGS needed to be formatted differently but extra spaces clearly could not break anything, one «broken» case in Lisp where empty components have a well-defined meaning, I see there is Lua case where empty component adds defaults, and I am not aware whether this has caught any real issues)
