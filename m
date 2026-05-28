From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 05:09:34 +0000
Message-ID: <509954.rc3315461181@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3315461181
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,128 @@
> [...]
> +    users.groups = mkIf (cfg.group == "unpackerr") {
> +      unpackerr = { };
> +    };
> +  };
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ Wekuz ];
> +  };

nit: better to not use nested `with` calls
```suggestion
  meta.maintainers = with lib.maintainers; [ Wekuz ];
```
