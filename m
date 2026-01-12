From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add an disableApps option
Date: Mon, 12 Jan 2026 16:50:28 +0000
Message-ID: <472499.c3739512880@nixpkgs.nixlore.dev>
In-Reply-To: <472499@nixpkgs.nixlore.dev>
References: <472499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472499#issuecomment-3739512880
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I read through all arguments and I agree with all the points. I myself have been maintaining also other installation methods for Nextcloud over the years including [NextCloudPI](https://github.com/nextcloud/nextcloudpi) and [ansible-collection-nextcloud-admin](https://github.com/nextcloud/ansible-collection-nextcloud-admin). How Nextcloud handles state vs config is through legacy `occ` commands making it a hell for sysadmins trying to have Configuration-as-Code / declarative config.

This got even worse after latest major version 32. Since you cannot have a fresh install using Nix options without `Security & setup warnings` from the pre-installed `app_api` and have to click to disable it. When we think about the end-users that not all the times are experts, this extra option could really help them achieve it with lower effort. This is mainly the reason I decided to propose the inverse of `enableApps`. I would like you to take this in consideration and also would like to hear the opinion of other maintainers (maybe @dotlambda and @provokateurin that are more active here).

I also understand adding this option makes the nix code harder to maintain, and to minimize that, all I could do is offer to help maintain Nextcloud also on Nixpkgs.
