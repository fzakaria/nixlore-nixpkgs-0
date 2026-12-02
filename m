From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 02 Dec 2026 00:48:27 +0000
Message-ID: <587981.rc4763183632@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4762589605@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4762589605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4763183632
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

You're right! https://github.com/NixOS/nixpkgs/blob/9aa1957a97793db1ac0df0b9f6a9d1da286a24f9/pkgs/by-name/ca/cacert/setup-hook.sh#L11
I didn't know. Let me fix this.
