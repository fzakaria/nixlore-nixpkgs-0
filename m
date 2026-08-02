From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Sun, 02 Aug 2026 19:24:39 +0000
Message-ID: <543345.c5159958526@nixpkgs.nixlore.dev>
In-Reply-To: <543345@nixpkgs.nixlore.dev>
References: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5159958526
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed one backport was missing (for gssdp_1_6) and opened a PR for that: #548085

Thanks!

> Shouldn't we keep the newest version of a package without a version suffix and then keep them separate for older versions?

I agree. Setting the default alias to an older version invites new derivations to use the default alias, which makes future cleanup more difficult. Also, at least to me, as a maintainer of a package, depending on a package with a version suffix in the attr name would suggest that I might be depending on a potentially outdated version. Setting the default alias to the latest version would also have the advantage that attr suffix and package version stay coherent (although for GNOME packages, it seems to be common practice to go by API compatibility).

So yeah, I do think we should eventually clean this up.
