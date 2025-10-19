From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 19 Oct 2025 22:48:38 +0000
Message-ID: <453557.rc2443532370@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2443532370
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwaccess.nix b/nixos/modules/security/pwaccess.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.sockets.pwaccessd.wantedBy = [ "sockets.target" ];
> +    systemd.sockets.pwupdd.wantedBy = [ "sockets.target" ];
> +
> +    # use pwacces passwd
> +    environment.systemPackages = [ cfg.package ];

this currently breaks the test, i'll have to investigate why.
