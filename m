From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Mon, 01 Dec 2025 22:51:37 +0000
Message-ID: <434574.rc2578984738@nixpkgs.nixlore.dev>
In-Reply-To: <434574.rc2575615730@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev> <434574.rc2575615730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2578984738
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -8,6 +8,10 @@
>  with lib;
>  let
>    cfg = config.services.prosody;
> +  hasMucNotificationsModule = lib.elem "muc_notifications" cfg.package.communityModules;
> +  communityModulesToEnable = map (
> +    x: if x != "muc_notifications" then "${toLua x};" else ""

Fixed. Not exactly as you suggested but in a similar way.
Thanks for review!
