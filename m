From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.{lix_2_93,git}.perl-bindings: init
Date: Fri, 10 Oct 2025 22:03:06 +0000
Message-ID: <435681.c3392445790@nixpkgs.nixlore.dev>
In-Reply-To: <435681@nixpkgs.nixlore.dev>
References: <435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435681#issuecomment-3392445790
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, it means that whatever you were doing to get nix-serve to work was relying on having a version of nix-serve designed for an older cppnix, which happened to be compatible with the perl api provided by lix packaging upstream. nix-serve has been updated in nixpkgs since whenever that was and thus *current* nix-serve will definitely not start up against lix due to cppnix rewriting the entire store perl api.

it may build but it will immediately crash at startup due to different api structure. 

I'm not planning to invest any effort in fixing nix-serve against lix or changing the lix perl bindings, personally.
