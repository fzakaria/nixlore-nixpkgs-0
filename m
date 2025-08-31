From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 31 Aug 2025 10:18:27 +0000
Message-ID: <426687.rc2312390211@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2312032272@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2312032272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312390211
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    services.memos.settings = lib.mkDefault {
> +      MEMOS_MODE = "prod";
> +      MEMOS_ADDR = "127.0.0.1";
> +      MEMOS_PORT = "5230";
> +      MEMOS_DATA = cfg.dataDir;
> +      MEMOS_DRIVER = "sqlite";
> +      MEMOS_INSTANCE_URL = "http://localhost:5230";
> +    };

TBH I have no idea why I let this definition of default value inside the config block ^^' If I remember correctly, I had an issue one day with these kind of freeform values and defining the defaults in the "default" attr of the option but after testing, it does indeed work correctly so, moved back to this default, it's way cleaner
