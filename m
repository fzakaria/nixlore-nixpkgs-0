From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.4 -> 3.8.6
Date: Thu, 09 Apr 2026 11:33:04 +0000
Message-ID: <477164.c4213821269@nixpkgs.nixlore.dev>
In-Reply-To: <477164@nixpkgs.nixlore.dev>
References: <477164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477164#issuecomment-4213821269
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect (though can't test) that the fix is simple as adding ++ lib.optional stdenv.hostPlatform.isDarwin libiconv to buildInputs, but it's slightly weird that there's no clear cause. It might be the intersection of this and another change, or entirely unrelated to this update at all.

This was fixed in https://github.com/NixOS/nixpkgs/pull/508131, but I wanted to document the issue here. This was caused by `autoconf` filing to detect libiconv on Darwin because it checks for a bug and rejects libiconv because of it. This bug is unlikely a problem in practice for most packages, so we can fix it like we did in that PR (and we did for gettext).
