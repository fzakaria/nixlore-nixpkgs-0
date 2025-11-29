From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 19:53:52 +0000
Message-ID: <453372.c3591900338@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591900338
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am seeing crashes on aarch64-linux, it's a different signature, but since this seems to be a compiler bug, could it be related? https://crash-stats.mozilla.org/report/index/fd99f57d-0ffa-4aac-aec0-ff5050251129
> 
> I cannot test [#462094](https://github.com/NixOS/nixpkgs/pull/462094) since it seems the 32GB RAM of my laptop is not enough to compile firefox :/
> 
> EDIT: note that this is with `browser.chrome.site_icons = false`

When did NixOS start using LLVM 21 to do `aarch64-linux` builds?

Here's a broad search for these crashes in NixOS builds (possibly a little too broad). They go back to NixOS 23.11. If a lot of them happen in builds that use earlier versions of LLVM, then these crashes are unrelated.

https://crash-stats.mozilla.org/search/?modules_in_stack=~libgallium&crashing_thread_name=Renderer&platform_pretty_version=~NixOS&date=%3E%3D2025-05-29T19%3A53%3A00.000Z&date=%3C2025-11-29T19%3A53%3A00.000Z&_facets=signature&_facets=platform_version&_facets=platform_pretty_version&_facets=proto_signature&_sort=-platform_pretty_version&_sort=-date&_columns=date&_columns=signature&_columns=product&_columns=version&_columns=build_id&_columns=platform_pretty_version#facet-platform_pretty_version
