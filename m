From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-imzo: add disable-startup option
Date: Sun, 30 Aug 2026 11:06:35 +0000
Message-ID: <541835.rc3889184195@nixpkgs.nixlore.dev>
In-Reply-To: <541835.patch.1906a49dc2c6@nixpkgs.nixlore.dev>
References: <541835@nixpkgs.nixlore.dev> <541835.patch.1906a49dc2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541835#discussion_r3889184195
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -22,17 +26,17 @@ in
> [...]
>  
> -      after = [
> +      wants = [
>          "network-online.target"
>          "graphical.target"
>        ];
> -      wants = [
> +      after = lib.optionals cfg.autostart [

Even if not auto-started, it should still be started after these targets, no? I think just unsetting `wantedBy` should be enough.
