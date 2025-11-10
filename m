From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gonic: 0.18.0 -> 0.19.0
Date: Mon, 10 Nov 2025 23:30:21 +0000
Message-ID: <451920.rc2512316459@nixpkgs.nixlore.dev>
In-Reply-To: <451920.rc2508391957@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev> <451920.rc2508391957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920#discussion_r2512316459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -10,6 +10,10 @@ let
>      mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
>      listsAsDuplicateKeys = true;
>    };
> +  assertKey = key: {

Sometimes you don't think about everything in the first review and only realize something later on when the code is clearer. My notifications are also pretty clogged since the introduction of the merge queue as I get multiple notifications for PRs being merged.

The assertion is now correct used in the context of the module system and I just wanted to clarify if we have other options, but as it seems like it there are none we don't have a better alternative than to assert this if the program is not starting without it. That is okay, but I always think it is nice if that can be avoided, to avoid it.
