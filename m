From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Sat, 08 Nov 2025 21:19:43 +0000
Message-ID: <459709.c3506929859@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-3506929859
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable, but it seems to fall in the "should not be listed at all" category, as this is not part of my package metadata and its absence is handled "gracefully"[^1]:

<https://github.com/NixOS/nixpkgs/blob/b8ca22dc7adb767cc1b13629607a4f37d47ff903/doc/languages-frameworks/python.section.md#how-to-add-optional-dependencies-python-optional-dependencies>

> The optional-dependencies attribute should only be used for dependency groups as defined in package metadata. If a package gracefully handles missing dependencies in runtime but doesn't advertise it through package metadata, then these dependencies should not be listed at all.

[^1]: Or at least it is guarded by a try / except: https://github.com/n8henrie/pycookiecheat/blob/fe0d6896eda7a5687460843102625fe2e3b6d485/src/pycookiecheat/chrome.py#L197

I'm not very familiar with nixpkgs exposing `optional-dependencies` in this way -- what is the benefit?
