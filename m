From: "Sivecano" <Sivecano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Fri, 25 Sep 2026 23:11:13 +0000
Message-ID: <563730.rc4109301406@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076355391@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076355391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4109301406
X-GitHub-Login: Sivecano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      # rhine
> +      gpl3Only
> +
> +      # wayland protocols
> +      mit
> +    ];
> +    mainProgram = "rhine";
> +    platforms = lib.platforms.linux;

rhine uses `inotify` which I think is linux-specific (though there are wrappers for it on  freeBSD for example) and `signalfd`  (not present on openBSD for example).
