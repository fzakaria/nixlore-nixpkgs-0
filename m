From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Wed, 12 Aug 2026 07:56:13 +0000
Message-ID: <520557.rc3764579189@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762405867@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762405867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3764579189
X-GitHub-Login: luytan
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

sure, cardwire reads the XDG_DATA_DIRS/applications of the user, it's used for an internal applicatons policy (a list of application with a toggle to allow or not GPU access). and /run/user is for the niri ipc (to get the application name using the pid)
