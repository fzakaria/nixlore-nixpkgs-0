From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sun, 30 Aug 2026 10:56:15 +0000
Message-ID: <550046.rc3889156982@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3888986874@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3888986874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3889156982
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +      '';
> +  };
> +
> +  defaultServiceConfig = {
> +    User = cfg.user;
> +    Group = cfg.group;
> +    WorkingDirectory = "${cfg.package}";
> +    StateDirectory = "greenlight";

Yes, that is a problem. It would be good to keep the secrets directory hidden, so do you need to have the storage directory globally readable? If not, then just setting `StateDirectoryMode=0700` should work
