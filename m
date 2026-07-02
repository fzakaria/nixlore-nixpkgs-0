From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml11: make maybe-uninitialized non-fatal for gcc 16
Date: Thu, 02 Jul 2026 12:17:11 +0000
Message-ID: <537650.c4865577852@nixpkgs.nixlore.dev>
In-Reply-To: <537650@nixpkgs.nixlore.dev>
References: <537650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537650#issuecomment-4865577852
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the first highlighted warning for `fmt` seems to be a  valid warning, `fmt` can be uninit here when `this->is_local_time()` is false. 

Afaict it does not matter here though as `fmt` is generally handled a bit more loosely (for what appears to be perf). The other warning occurrences look similar, and I'm in favor of just disabling the warning here.

---

It might be worth to eventually raise this to upstream, as other consumers of toml11 will probably face a similar issue when adopting GCC 16. If we could get this fixed there, it would be preferable. Although I personally wouldn't expect it be resolved swiftly, upstream seems slightly overloaded with maintenance of issues.
