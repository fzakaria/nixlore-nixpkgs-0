From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 21 Sep 2025 06:53:52 +0000
Message-ID: <431371.rc2365983286@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2365961265@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2365961265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2365983286
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,277 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapper $out/app/dingtalk/com.alibabainc.dingtalk $out/bin/dingtalk \
> +      ''${qtWrapperArgs[@]} \
> +      --argv0 com.alibabainc.dingtalk \
> +      --chdir $out/app/dingtalk \
> +      --set QT_QPA_PLATFORM "wayland;xcb" \
> +      --set QT_AUTO_SCREEN_SCALE_FACTOR 1 \

To avoid possible compatibility problems, i thought
