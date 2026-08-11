From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:14:42 +0000
Message-ID: <520557.rc3762405867@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762405867
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,88 @@
> [...]
> +        NoNewPrivileges = true;
> +        ProtectClock = true;
> +        ProtectSystem = "strict";
> +        StateDirectory = "cardwire";
> +        StateDirectoryMode = "0700";
> +        ConfigurationDirectory = "cardwire";
> +        ConfigurationDirectoryMode = "0700";
> +        ProtectHome = "read-only";

It's not immediately clear to me why the service would need to read either of `/home`, `/root` or `/run/user/<uid>`, hope you don't mind if I ask?
