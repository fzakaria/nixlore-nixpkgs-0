From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Mon, 21 Jul 2025 11:29:57 +0000
Message-ID: <426616.c3096304966@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3096304966
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified the series of `remove disabled ..` commits. That works well.

Unfortunately the `treewide: cleanup after pythonOlder n. 1: unused args` is not easily verified. There are manual changes in there and it's really hard to verify that all non-pythonOlder changes have been reverted (if needed). You did some manually, but I can't really confirm whether that's everything that could have been wrongly touched there. My limited testing showed that some removals were missing as well.

Here's a suggestion on how to improve this commit:
- Before all the `remove disabled..` commits, create a commit where you grep for files with `pythonOlder` in them and then run `deadnix` on them. Commit all of these changes.
- Then do all the `remove disabled` commits.
- Then run deadnix on the changed files again. This should *only* contain "new" changes wrt to pythonOlder.
- After all of that, remove the changes that you *don't* want from the first deadnix commit. Either drop the whole commit or just remove those that should not be applied. The list is much more limited and can be manually checked, I think, even if you don't drop the full thing.

This makes the 1st deadnix commit reviewable and the second deadnix commit reproducible.

(I did not look into the comments, yet - will do that in the next iteration)
