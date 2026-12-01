From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Tue, 01 Dec 2026 23:36:52 +0000
Message-ID: <587981.rc4762589605@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4762589605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201233652.nYSXsmWuDpGptfSBvUP20O2GbQ7CIhYWOnWHIwCeyr0@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = "version";
> +
> +  preCheck = ''
> +    # agent_core's TLS tests build a rustls client and fail when the CA store is empty.
> +    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"

Do we get the same when we add cacert? It should have a hook that does this.
