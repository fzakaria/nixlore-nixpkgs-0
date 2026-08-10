From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 04:19:52 +0000
Message-ID: <549066.c5235816117@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5235816117
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a quick review, I decided to remove all the `-f` in the rm part, and a lot of them are just useless.
So I removed them and removed all the -f to have a noisy crash on the next updates if a lib is removed (possibly to be replaced with another that requires work on our side).
Except for `cat ${jdk-modules}/manifest.txt | xargs -I {} -- rm -fR {}`.
