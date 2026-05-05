From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.11] python3Packages.pyopenssl: backport 26.0 security fixes
Date: Tue, 05 May 2026 16:44:22 +0000
Message-ID: <510573.c4381238407@nixpkgs.nixlore.dev>
In-Reply-To: <510573@nixpkgs.nixlore.dev>
References: <510573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510573#issuecomment-4381238407
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The probability that Ceph actually uses those callbacks is low (though I haven't checked), but actually backporting is more or less trivial.
The changes are very localized and the brunt of the merge conflict comes from the Changelog which we can just not pull in.

Attached is [a cherry-pick of the `57f09bb` and `d41a814` commits](https://github.com/user-attachments/files/27408909/pyopenssl-510573.patch) onto the *23.1.x* branch (which is equivalent to the *23.1.1* tag)
I've tested none of it so far, and it may be woefully superfluous, but actually backporting was easy enough, so vendoring these patches until 25.11 runs out of support may be the path of least resistance.

Feel free to pick this up here, otherwise I'll see if I get around to opening a proper PR tomorrow.
