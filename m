From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Wed, 09 Dec 2026 03:29:36 +0000
Message-ID: <599632.c7539312393@nixpkgs.nixlore.dev>
In-Reply-To: <599632@nixpkgs.nixlore.dev>
References: <599632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599632#issuecomment-7539312393
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDK 27 is not backportable to 26.05 (it would require non-trivial LLVM backports among other things). So I've looked into making 162 build with SDK 26.

---

The new SDK 27 API used in 162 was added to [work around](https://bugzilla.mozilla.org/show_bug.cgi?id=2091837) a change in behavior introduced in AppKit 27. Older versions of SDK were showing icons in menu items by default, but with new 27+ those icons are not shown by default, and if app authors want to keep them, they have to call this new API.

**Builds that used old macOS SDKs (26 and below) are NOT affected by the bug. For 26.05, we don't need the fix, and we don't need the new SDK.**

There are two paths to consider:

1) [introduce missing APIs](https://gist.github.com/booxter/e759dda41afb5b7d5eb61e5cc73df284).
2) revert the patch that introduced new API calls.

I can confirm that both paths build and run on macOS 27, with icons shown for menu items as expected.

The revert can be achieved with:

```nix
(fetchpatch {
  url = "https://github.com/mozilla-firefox/firefox/commit/0ac748d4e5b7fa048f165f8abfcb2aefe2
b099e8.patch";
  hash = "sha256-c5ISr4UUYaYBjNKV98nxXPztpr+p7/HdE+8nVZqU8Kw=";
  revert = true;
})
```

For 26.05, I prefer the revert because we can then avoid carrying our own custom patch for 1. The drawback is that we are stuck on the old SDK that is not aligned with upstream, but it's a tiny problem since 26.05 is dying in the next few weeks anyway.

For 26.11, I think it's better to stick to SDK 27, because we should expect a lot of major version updates in the next 6 months of the branch lifetime, and it's better to go through them more aligned with upstream.
