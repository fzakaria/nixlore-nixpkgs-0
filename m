From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfmt: rename attribute to jfmt-rs
Date: Sun, 18 Oct 2026 14:02:23 +0000
Message-ID: <575288.rc4307312956@nixpkgs.nixlore.dev>
In-Reply-To: <575288.patch.e5cf1200de21@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev> <575288.patch.e5cf1200de21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288#discussion_r4307312956
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfmt-rs/package.nix b/pkgs/by-name/jf/jfmt-rs/package.nix

you should just need to add `__structuredAttrs = true;` somewhere in this file. that will cause a rebuild, but shouldn't break anything; this is a fairly boring rust package and there's nothing in here that should change with structuredAttrs.

ci just considers this a new package because it doesn't have a concept of "renames". in its mind, this is adding jfmt-rs and removing jfmt. it's not a huge deal for this pr, mostly just a bit of churn, but no harm in adding it.
