From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyauth: add enableUnixSocket option
Date: Mon, 04 May 2026 04:05:30 +0000
Message-ID: <516128.rc3179337245@nixpkgs.nixlore.dev>
In-Reply-To: <516128.rc3178778759@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev> <516128.rc3178778759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128#discussion_r3179337245
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -181,6 +200,8 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.dataDir;
> +        RuntimeDirectory = lib.mkIf cfg.enableUnixSocket "tinyauth";
> +        RuntimeDirectoryMode = lib.mkIf cfg.enableUnixSocket "750";

Thanks, fixed.
