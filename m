From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Sun, 23 Aug 2026 12:30:57 +0000
Message-ID: <553311.rc3838499439@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3838499439
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kvrocks-backup.nix b/nixos/modules/services/backup/kvrocks-backup.nix
> @@ -0,0 +1,183 @@
> [...]
> +      after = [ "kvrocks.service" ];
> +
> +      path = [
> +        pkgs.coreutils
> +        pkgs.gnugrep
> +      ];
> +
> +      script = ''

With a large script like this, it might be a good idea to enable `enableStrictShellChecks`.
