From: "GitMensch" <GitMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCOBOL package cleanup
Date: Fri, 20 Feb 2026 16:43:00 +0000
Message-ID: <492075.c3935949958@nixpkgs.nixlore.dev>
In-Reply-To: <492075@nixpkgs.nixlore.dev>
References: <492075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492075#issuecomment-3935949958
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrdavidlang - if you could do any of the normal PR requirements (other than "it still passes CI", which the current PR does) - especially tests - then that would be quite useful (I'm not a Nix user but have recognized issues when inspecting the package as the upstream maintainer).

The open questions are still open, so guidance on those would be good:

> * if there is no VCS build the related entries may be deleted

If someone can tell me about the question _how_ the vcs only parts should be removed (extra commit so they may be added again later or force-push of a single commit) that would be helpful as well.

> * the COBOL test source may be adjusted for no leading spaces - either with explicit -fformat=free or GC 3.2+ auto-recognition or with (older) alias --free
> 
> * the sanity check should be done after the install, the rest before

Those two should likely be tackled by a nix contributor (but I can adjust if told "how").

> * in case of failing "make check" (currently for darwin) I found no error logs - using `| make check TESTSUITEFLAGS="--recheck --verbose"` would provide those in the build output itself

if there is no easily accessible build log (other systems have a note which files to "keep" in case of failures), then I'd suggest to add that code - but again, I'm not sure if that would be fine or not.
