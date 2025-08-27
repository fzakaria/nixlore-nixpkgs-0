From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 16:01:28 +0000
Message-ID: <435930.rc2304482136@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304411318@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304411318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304482136
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix

There's a bunch of things in here that are odd (pre-existing):

1. The license is a key in `lib.licenses`, not the license
2. longDescription is description (fixed in this version)
3. no ability to pass anything other in meta than the set of meta variables already set
4. no ability to use `overrideAttrs` because of no `lib.extendMkDerivation`
5. alternate behavior between using `fetchzip` and `fetchurl`
