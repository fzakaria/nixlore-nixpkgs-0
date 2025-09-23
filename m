From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix downloadToTemp & hashedMirrors
Date: Tue, 23 Sep 2025 19:18:06 +0000
Message-ID: <445592.r3259302922@nixpkgs.nixlore.dev>
In-Reply-To: <445592@nixpkgs.nixlore.dev>
References: <445592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445592#pullrequestreview-3259302922
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's make the derivation `exit 1` in this case. It's a programming error to specify this combo, as it will always fail; we shouldn't try to make specifying `dontFetch` and `downloadToTemp` together work.
