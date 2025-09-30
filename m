From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 11:26:27 +0000
Message-ID: <431371.rc2391017053@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2366115632@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2366115632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2391017053
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s $out/lib/com.alibabainc.dingtalk $out/bin/dingtalk
> +    chmod +x $out/bin/dingtalk
> +
> +    wrapProgram $out/bin/dingtalk \
> +      "''${qtWrapperArgs[@]}" \
> +      --chdir $out/lib \
> +      --unset WAYLAND_DISPLAY \

Yes, it has a badly work, manifested as chaotic window logic and an explosive increase in floating window registrations
