From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 21 Sep 2025 08:49:23 +0000
Message-ID: <431371.rc2366115632@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2366115632
X-GitHub-Login: ghost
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

Does this not work on Wayland or does it work badly? It would be better to add a comment
