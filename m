From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: fix env SSH_AUTH_SOCK
Date: Wed, 25 Nov 2026 15:36:30 +0000
Message-ID: <531473.rc4697260379@nixpkgs.nixlore.dev>
In-Reply-To: <531473.patch.c7398fe94d02@nixpkgs.nixlore.dev>
References: <531473@nixpkgs.nixlore.dev> <531473.patch.c7398fe94d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531473#discussion_r4697260379
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -45,5 +45,11 @@ in
>        user.services.gcr-ssh-agent.wantedBy = [ "default.target" ];
>        user.sockets.gcr-ssh-agent.wantedBy = [ "sockets.target" ];
>      };
> +
> +    environment.extraInit = ''

Maybe add a comment here, saying something like "For non-systemd managed sessions"? (Because this is not needed when using GNOME.)
