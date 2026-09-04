From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 04 Sep 2026 17:34:42 +0000
Message-ID: <518717.rc3936477713@nixpkgs.nixlore.dev>
In-Reply-To: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev> <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#discussion_r3936477713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/config-data-item.nix b/lib/services/config-data-item.nix
> @@ -51,6 +51,16 @@ in
>        type = types.path;
>        description = "Path of the source file.";
>      };
> +
> +    applyChanges = mkOption {

Apply is a bit vague. It seems to cover both restarting and reloading, and I guess that's why you've introduced a new term. Trying to generalize the two makes this more complex than necessary.
Perhaps more straightforward: `onReload = "restart";` `onReload = "reload";`, with a note in the description that if the service does not support reloading it will restart.
