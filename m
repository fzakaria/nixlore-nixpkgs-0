From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Wed, 12 Aug 2026 09:49:11 +0000
Message-ID: <551178.c5265096096@nixpkgs.nixlore.dev>
In-Reply-To: <551178@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#issuecomment-5265096096
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you aware of tests in #550916 and #550890, so closing them in favor of this pr

- https://github.com/NixOS/nixpkgs/pull/550890 should be covered
- #550916: Gap: Environment variables not covered. I'd like to defer that into a follow up to keep the scope reviewable.
Added `fetchedSourceNameDefault`, behaves as expected. Merging broken for nixos; types.uniq triggers an error for direct nixpkgs imports 

I found way more environment variables that need to be tested:

`NIXPKGS_CONFIG`, `NIXPKGS_ALLOW_UNFREE`,  `NIXPKGS_ALLOW_INSECURE`, ,`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM`
 `NIXPKGS_ALLOW_NONSOURCE`
 `NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE` 
 `UPDATE_NIX_ATTR_PATH`
 `NIXPKGS_ALLOW_BROKEN`
 `HOME`
 
 Adding all of them now would potentially bloat the PR.
