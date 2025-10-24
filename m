From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix listenOnPort option
Date: Fri, 24 Oct 2025 15:48:03 +0000
Message-ID: <455222.rc2461080814@nixpkgs.nixlore.dev>
In-Reply-To: <455222.rc2460711107@nixpkgs.nixlore.dev>
References: <455222@nixpkgs.nixlore.dev> <455222.rc2460711107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455222#discussion_r2461080814
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -107,8 +107,12 @@ let
>        acl badnetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
>  
>        options {
> -        listen-on { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };

It's not removed? I just readd the extra parameter `port`
