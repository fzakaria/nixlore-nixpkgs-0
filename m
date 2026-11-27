From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libe57format: 3.3.0 -> 3.4.1
Date: Fri, 27 Nov 2026 00:30:34 +0000
Message-ID: <555869.c7206519566@nixpkgs.nixlore.dev>
In-Reply-To: <555869@nixpkgs.nixlore.dev>
References: <555869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555869#issuecomment-7206519566
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has a security fix:

> This release fixes a potential security issue with XML parsing and fixes a crash with an invalid E57 file.

3.4.0 also says

> This release makes some cmake changes for packaging on Linux distributions, adds handling of the DIST camera distortion extension, fixes several crashes with invalid E57 files, and fixes a handful of other issues.

But we don't seem to need that (yet). I spotted these commits which might be useful for nixpkgs:

* [{cmake} Allow external googletest](https://github.com/asmaloney/libE57Format/commit/ad54a32b22d4df96f569f667610f4a883c8f51ff)
* [{cmake} Add status message when using external CRCpp](https://github.com/asmaloney/libE57Format/commit/3a5069925ea6632a11633a2385c98c5100f6e488)

This might allow us to clean up our

```
    rmdir test/extern/googletest
    ln -s ${gtest.src} test/extern/googletest
```

a bit.
