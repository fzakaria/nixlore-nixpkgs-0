From: "mariovagomarzal" <mariovagomarzal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plastexshowmore: 0.1.0 -> 0.0.2
Date: Sun, 22 Mar 2026 17:29:00 +0000
Message-ID: <496096.c4106642992@nixpkgs.nixlore.dev>
In-Reply-To: <496096@nixpkgs.nixlore.dev>
References: <496096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496096#issuecomment-4106642992
X-GitHub-Login: mariovagomarzal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @xhalo32, @NickCao. I think I can clarify the confusing 0.1.0 -> 0.0.2 version bump in the title.
The initial release of plastexshowmore had 0.0.1 in `setup.py`, but the corresponding git tag was incorrectly set to 0.1.0. When Patrick Massot released 0.0.2, he used the correct tag this time. So the package was effectively never really at 0.1.0, that tag was a mistake.
This also explains the build failure I mentioned: leanblueprint 0.0.20 requires `plastexshowmore >= 0.0.2`, but nixpkgs currently has 0.0.1 (packaged under the erroneous 0.1.0 tag). I think merging this PR would fix it.
Is there anything blocking this? Happy to help if needed.
