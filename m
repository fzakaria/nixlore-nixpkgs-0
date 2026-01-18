From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crossmacro: init at 0.9.6
Date: Sun, 18 Jan 2026 18:15:03 +0000
Message-ID: <481216.rc2702615364@nixpkgs.nixlore.dev>
In-Reply-To: <481216.patch.78c93bb2867e@nixpkgs.nixlore.dev>
References: <481216@nixpkgs.nixlore.dev> <481216.patch.78c93bb2867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481216#discussion_r2702615364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossmacro-daemon/package.nix b/pkgs/by-name/cr/crossmacro-daemon/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      $out/share/polkit-1/actions/org.crossmacro.policy
> +
> +    install -Dm644 scripts/assets/50-crossmacro.rules \
> +      $out/share/polkit-1/rules.d/50-crossmacro.rules
> +
> +    if [ -f $out/lib/crossmacro-daemon/CrossMacro.Daemon ]; then
> +      patchelf --add-needed libsystemd.so.0 $out/lib/crossmacro-daemon/CrossMacro.Daemon
> +    fi

We should make this dependend on stdenv.hostPlatform.isLinux instead of if the binary exists
