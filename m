From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Tue, 24 Feb 2026 06:28:29 +0000
Message-ID: <486209.c3949512837@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209#issuecomment-3949512837
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two options:

One is to move this forward and merge it. I've tested it by installing this into a fresh machine and tried to use it without issues. The way how it works it to test against the group membership, which GID is behind this group is not relevant for this. The linked discussion from the project in https://github.com/NixOS/nixpkgs/pull/486209#issuecomment-3901398282 is about this problem and indicates that there is no issue.

The other option which I see is to try to be extra careful and double check with the project by explicitly asking again, because the linked discussion is in terms of the answer not as clear as it could be I think.

From my side I would go forward with this change because it brings this package in line with the default behavior of other services. There is also no issue in upgrading, because the GID on existing installations just stays at 2000.

IMO, since you are the maintainer, it's your call to make. If you prefer this to be double checked with the project, then I am happy to help with that.
