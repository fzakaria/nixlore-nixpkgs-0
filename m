From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags when NIX_CFLAGS_COMPILE exists outside of env
Date: Mon, 01 Sep 2025 13:24:04 +0000
Message-ID: <438709.r3173648463@nixpkgs.nixlore.dev>
In-Reply-To: <438709@nixpkgs.nixlore.dev>
References: <438709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438709#pullrequestreview-3173648463
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From the PR headmatter:

> But now it fails in php

This giant callstack makes me believe this PR isn't suitable for merging yet. I'd like to merge something that fixes an entire problem, rather than moving the symptom from one location to another.

This appears to be a `__structuredAttrs`-related issue. Is that right?

It also undoes the last change to the helper by @Artturin in https://github.com/NixOS/nixpkgs/pull/225929. Let's direct our attention to making the location of `NIX_CFLAGS_COMPILE` canonical throughout nixpkgs, or having a more compelling reason for the code in this PR other than a symptom shifting from one location to another.
