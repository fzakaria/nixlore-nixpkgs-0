From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.acl: fix
Date: Sat, 14 Nov 2026 19:17:09 +0000
Message-ID: <588054.c6882859476@nixpkgs.nixlore.dev>
In-Reply-To: <588054@nixpkgs.nixlore.dev>
References: <588054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588054#issuecomment-6882859476
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding a fix, I was going crazy over the last few days trying to find the reason for the tests failing on only some of my machines.

Is there a reason a new pull request was created instead of commenting on the existing pull request?

> Although would 755 really not be enough?

I think the issue is libtool generating `lt-setfacl`, which can fail if the first invocation of `setfacl` happens to be a test script not running as `root`.
I applied the changes to the existing pull request and successfully ran the tests on both of my machines.
