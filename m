From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crontab: drop duplicate package
Date: Tue, 25 Aug 2026 19:28:28 +0000
Message-ID: <556348.c5415613442@nixpkgs.nixlore.dev>
In-Reply-To: <556348@nixpkgs.nixlore.dev>
References: <556348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556348#issuecomment-5415613442
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last PR introduced this duplicate python package, it was already packaged before the PR in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/parse-crontab/default.nix

Here we are talking about a package called `python3Packages.parse-crontab` that violates our guidelines and should have been introduced in the first place. It looks like a "workaround" to get #547607 in.

Well, I explained in details in #548699 why it doesn't make sense to add an alias. Thus, I fixed it the proper way by actually pointing to the right module. Everything inside Nixpkgs was migrated. Which leaves the users that are pulling the module manually after checking PyPI. Personally I doubt that there are many users as I never had a complain after I introduced the "wrong `python3Packages.crontab`" that pointed to the wrong source. #547607 would have been the first one if done properly.

Now the correct package (`python3Packages.crontab`) is removed instead of `python3Packages.parse-crontab`. IMHO, running with it will be a boomerang. We will see how this plays out...

This PR should be reverted, `python3Packages.parse-crontab` removed and the alias adjusted.
