From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildUBoot: switch to using lib.extendMkDerivation
Date: Sat, 16 Aug 2025 05:22:21 +0000
Message-ID: <434135.c3193403030@nixpkgs.nixlore.dev>
In-Reply-To: <434135@nixpkgs.nixlore.dev>
References: <434135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434135#issuecomment-3193403030
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason not to backport this?

This change is intended to be backward compatible, though I may have potentially missed the mark in that goal. I could see a scenario where a user was accidentally passing an argument that would have been a mistake with the current `buildUBoot` (e.g. `makeFlags`), in which case they would end up with a different derivation with this change, since we end up concatenating the `makeFlags` passed from a user. But I would consider that scenario a misuse of the current `buildUBoot`, so I'm not sure if it should be considered.

So from that perspective, as long as we don't see any potential incompatibilities (minus the one mentioned above), I'm fine with a backport.
