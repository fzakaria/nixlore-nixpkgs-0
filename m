From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 01:01:16 +0000
Message-ID: <506793.rc3036244529@nixpkgs.nixlore.dev>
In-Reply-To: <506793.patch.20b7f2410bd1@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.patch.20b7f2410bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036244529
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -107,8 +107,9 @@ rec {
>          passthru = if drv ? passthru then drv.passthru else { };
>        }
>        // (drv.passthru or { })

What's the impact of these three lines? It looks like they're duplicative.
