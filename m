From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 12:14:08 +0000
Message-ID: <431371.rc2391166676@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2391166676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +      "''${qtWrapperArgs[@]}" \
> +      --chdir $out/libexec \
> +      --unset WAYLAND_DISPLAY \
> +      --prefix LD_PRELOAD : "$out/libexec/libcef.so" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
> +
> +    # Install icon
> +    install -Dm644 $out/libexec/Resources/image/common/about/logo.png $out/share/pixmaps/dingtalk.png

If it is the right size put it into $out/share/icons/hicolor directory, otherwise ignore my comment.
