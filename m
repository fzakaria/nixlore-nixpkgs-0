From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] NixOS/plasma6: Modularize various services, avoid "with" & mixed use of "lib." / "inherits"
Date: Tue, 23 Jun 2026 09:22:32 +0000
Message-ID: <534124.rc3458527584@nixpkgs.nixlore.dev>
In-Reply-To: <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
References: <534124@nixpkgs.nixlore.dev> <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124#discussion_r3458527584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -71,128 +71,135 @@ in
>      qt.enable = true;
>      programs.xwayland.enable = true;
>      environment.systemPackages =
> -      with kdePackages;

We don't want to have that big top-level with but replacing it with attrValues is also ugly. I think we are good when we just use it directly before lists.
