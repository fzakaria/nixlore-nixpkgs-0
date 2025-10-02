From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tts-mod-vault: init at 1.3.0
Date: Thu, 02 Oct 2025 00:46:06 +0000
Message-ID: <447626.r3291736371@nixpkgs.nixlore.dev>
In-Reply-To: <447626@nixpkgs.nixlore.dev>
References: <447626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447626#pullrequestreview-3291736371
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good progress. The only things missing are the icon and desktop file stuff, and cleaning up the commits.

For an example how to do the desktop and icon thing take a look at this: https://github.com/NixOS/nixpkgs/blob/2c3e48fb04e93a1d1324d56437ffcf1c1940baf6/pkgs/by-name/sl/sly/package.nix#L25-L28

For the commit cleanup. The end result should be that there are only two commits. 
The first one is the one that adds you as a maintainer to the list, the second is the one that adds this package with you as a maintainer. The order is important so that these commits work independently of each other. Otherwise someone could theoretically use nixpkgs on the commit that adds the package, missing the one that adds you as a maintainer, and therefor the whole thing doesnt work because its looking for a maintainer that doesnt exist to its knowledge.

The way to clean it up is "undo"ing all commits you did, "staging" the changes to the maintainers list file, "committing" them with the proper commit message, then "staging" the changes with the package, and "committing" that with a proper name as well. 
Then you should have two commits that you didnt push yet, but all the old ones that we can see in the history rn are gone. Then you "force push" your two commits, essentially deleting the current 7 commits, replacing them with the two proper ones. 

If you are unsure how to "undo" or "stage" or "commit" or "force push", simply google these terms, there are good explanations online, no matter if you are gonna use git in the CLI or VSCodes built in source management.
