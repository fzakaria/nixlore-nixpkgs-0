From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformioPackages: move packages inside to top-level
Date: Tue, 26 Aug 2025 17:54:22 +0000
Message-ID: <437191.r3156711486@nixpkgs.nixlore.dev>
In-Reply-To: <437191@nixpkgs.nixlore.dev>
References: <437191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437191#pullrequestreview-3156711486
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are already built as well, because they are exposed as top-level attributes, too.

This looks to me like a case where the logic here should maybe be moved inside the package's file instead and then a simple `inherit (callPackage ...) platformio platformio-core;` should be done?

I don't understand why `platformioPackages` is explicitly exposed for nixos search, though.

@makefu @mogorman can anyone help us here?
