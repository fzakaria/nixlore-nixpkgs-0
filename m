From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 21:22:23 +0000
Message-ID: <498942.rc2997736563@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc2997041723@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc2997041723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997736563
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,148 @@
> [...]
> +          ProtectProc = "invisible";
> +          ProcSubset = "pid";
> +          DeviceAllow = "";
> +        };
> +    };
> +
> +    systemd.tmpfiles.rules = lib.optionals (cfg.ingestDir != "/var/lib/shelfmark/books") [
> +      "d '${cfg.ingestDir}' 0750 - - - -"

Done. Removed `ExecStartPre`. Only `tmpfiles` remains for the default case.
