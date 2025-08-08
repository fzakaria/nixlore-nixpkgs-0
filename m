From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 22:02:54 +0000
Message-ID: <431820.c3169408043@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3169408043
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the benefit you see to it?

So if we were *just* producing packages for Windows, I would agree with you --- let's just do it the MinGW way. Done! But Nixpkgs will continue to produce packages for Unix of course. It will be, as far as I know, one of the only package sets to produce packages for both Windows and Unix. 

Because neither one of those is going away, I want to be very careful to avoid platform-specific special cases we can get away with avoiding. The original issue outlines, with the example of conditional locations, and conditional sets of outputs, the special cases that would be avoided. I think that is very good --- it means we will piss off the vast majority of current Nixpkgs users/contributors who don't care about Windows a lot less.

> How do you anticipate effecting this deviation?

The various setup hooks and whatnot already pass `--bindir=...`, `--libdir=...` etc. for sake of multiple outputs. My hope is such stuff will work this way, long term, for this problem too.

When build systems choose to support the MinGW way by simply having an "on Windows install shared libraries in the bin dir" special case, we're a bit out of luck, spending effort undoing that special case. However, if build systems instead have a separate `sharedlibdir` and `staticlibdir`, (with just the defaulting value for `sharedlibdir` being platform-specific), then we are in luck.

Move-to-output hacks (which can be done across-the-board, not per-package) can be a fine short-term solution, but ultimately I would want to work with CMake, Meson, etc. to have their architecture be like the previous paragraph --- and from their vantage point, I would say even if you don't care about nixpkgs specifically, confining platform-conditional logic to the default-value-providing code path, rather than the main code paths, is just better software engineering practice.
