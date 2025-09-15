From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 15:54:17 +0000
Message-ID: <442652.c3292872046@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3292872046
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note that [Python 3.11 is still supported upstream until October 2027](https://devguide.python.org/versions/).
> While the NixOS support timeline may vary, saying it "isn't realistically supported anyway" is a bit misleading especially given the glacial pace at which some software development happens.

The interpreter is supported both upstream and downstream, but the *Nixpkgs Python package set* is not really  supported with 3.11. We only recurse into two versions at a time; right now that’s 3.12 and 3.13, and it’ll be 3.13 and 3.14 in not too long; that means 3.11 gets very limited CI coverage, and is not a priority for the limited resources of the Nixpkgs Python maintainers. So I would say that switching Ceph to 3.12 (and 3.13 as soon as that’s possible, too) is a high priority to avoid breaking changes like these.
