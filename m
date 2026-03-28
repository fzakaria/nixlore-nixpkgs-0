From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sat, 28 Mar 2026 20:53:50 +0000
Message-ID: <504471.c4148795500@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4148795500
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I agree the licence shouldn’t be an issue in that case – but I rather wanted to check if you’d have an explicit objection to dropping the feature flag (e.g. perhaps because you consider GnuTLS support second‐class to wolfSSL in some way).

All else being equal, one fewer TLS library we have to care about and keep an eye on the security and licence of is a good thing, and in this case upstream has made very questionable decisions like incompatibly changing the licence in a CVE‐fixing patch release, and establishing an odd [GPLv2 “exception mechanism”](https://github.com/wolfSSL/wolfssl/blob/master/LICENSING) that seems pretty legally confusing to me.

My inclination is that since there are so few users in tree, and even fewer users for which it’s not an optional feature flag, it makes sense to reduce our general exposure to wolfSSL, or possibly even drop it entirely if that’s viable. Almost everything that supports it also supports OpenSSL, Mbed TLS, or GnuTLS, which are so much more widely used and therefore definitely not going away any time soon, and have simpler licensing situations. Dropping wolfSSL immediately may not be viable, given `rpcs3` and `art-standalone`, but my preference is to remove it from everywhere else in the absence of package maintainer objections, to mitigate the risk of any future licensing issues and reduce our exposure to any future CVEs :)

(FWIW, git.madhouse-project.org seems to be down for me.)
