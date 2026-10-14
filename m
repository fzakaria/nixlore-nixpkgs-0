From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:16:39 +0000
Message-ID: <506976.rc4270057388@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270057388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +      script = ''
> +        if [ ! -s ${localTokenFile} ]; then
> +          ${lib.getExe pkgs.openssl} rand -base64 48 > ${localTokenFile}.new
> +          mv ${localTokenFile}.new ${localTokenFile}
> +        fi
> +        printf '*:%s\n' "$(cat ${localTokenFile})" > ${localPeersFile}.new
> +        mv ${localPeersFile}.new ${localPeersFile}
> +        chmod 0400 ${localTokenFile} ${localPeersFile}

This probably leaves a short race condition where the files have the wrong permissions. Please adjust umask instead.
