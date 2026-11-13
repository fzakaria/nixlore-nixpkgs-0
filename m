From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bootvine: start service before shutdown.target
Date: Fri, 13 Nov 2026 07:40:50 +0000
Message-ID: <587529.rc4560853743@nixpkgs.nixlore.dev>
In-Reply-To: <587529.patch.2ea5da3db446@nixpkgs.nixlore.dev>
References: <587529@nixpkgs.nixlore.dev> <587529.patch.2ea5da3db446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587529#discussion_r4560853743
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -99,6 +99,7 @@ in
>        bootvine-shutdown = {
>          description = "Live dependency tree of shutdown jobs";
>          wantedBy = [ "shutdown.target" ];
> +        before = [ "shutdown.target" ];

Looks good shouldn’t we also add a regression test for such cases or is it obvious enough?
