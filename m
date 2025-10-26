From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Sun, 26 Oct 2025 04:20:21 +0000
Message-ID: <455710.c3448001170@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#issuecomment-3448001170
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt. I'm not sure whether this is an elegant or ugly structure, but it does achieve the goals I set:
  1. Keeps the main definition for `libbluray` in the `by-name` tree
  2. Should cause the build for `libbluray-full` to be verified whenever a PR targetting `libbluray` is submitted
  3. Allows users to bind `libbluray` to `libbluray-full` in an overlay without causing an infinite recursion

My technique does have the outcome that the variant package is available as an attribute of the "main" one (this is the part that I'm least confident in).

We'll see if the linter likes this better. I'm hoping so, since I'm no longer referring to an outside directories in the `by-name` tree, even though I did technically add a new package that is outside of it.
