From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Tue, 18 Aug 2026 14:01:29 +0000
Message-ID: <553832.c5329274010@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#issuecomment-5329274010
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess if we added a check early in the already existing tests that just skips the Mon and OSD creation if they already exist (and then also have the Mon data in a place that isn't ephemeral), we could tell the test driver to reuse the images (`--keep-machine-state`); basically just run the test once, then rerun the test with the new version. That would however only really be useful for testing manually, unless we plan on having multiple versions in-tree we can't have a regular test use both :/
