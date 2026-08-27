From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nebula: 1.10.3 -> 1.11.1
Date: Thu, 27 Aug 2026 07:28:07 +0000
Message-ID: <556602.c5435765477@nixpkgs.nixlore.dev>
In-Reply-To: <556602@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602#issuecomment-5435765477
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes marked as breaking interestingly aren't as "breaking"	 as this one. 

Log format changes, and:

```
firewall.inbound_action and firewall.outbound_action (used to set reject vs. drop policy) were each being
applied to the opposite direction, that is now corrected. This only affects how blocked packets are answered, not
which packets the firewall allows or denies. If you set either of these you are getting the behavior of the other
one today and likely want to swap them before upgrading. (#1798)
```

In any case, I was able to upgrade to this no problem, but I'm split on the backport because it broke NixOS tests but contains a lot of bugfixes.
