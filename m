From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gerrit: Allow configuring custom service directories
Date: Thu, 18 Dec 2025 15:57:48 +0000
Message-ID: <448879.rc2631651858@nixpkgs.nixlore.dev>
In-Reply-To: <448879.rc2404535118@nixpkgs.nixlore.dev>
References: <448879@nixpkgs.nixlore.dev> <448879.rc2404535118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448879#discussion_r2631651858
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -224,11 +236,11 @@ in
>          LimitNOFILE = 4096;
>          StandardInput = "socket";
>          StandardOutput = "journal";
> -        StateDirectory = "gerrit";
> +        StateDirectory = lib.mkIf (cfg.stateDir == "/var/lib/gerrit") "gerrit";

Honestly I'm not a fan of this solution. Having multiple places where the application data can be accessed feels very confusing to me. If users want that they can do it themselves, but I don't like to configure that by default.
