From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Wed, 21 Oct 2026 16:47:13 +0000
Message-ID: <560225.rc4339464086@nixpkgs.nixlore.dev>
In-Reply-To: <560225.rc4339416664@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev> <560225.rc4339416664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4339464086
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
> @@ -1,36 +1,219 @@
> [...]
> +    patchelf --replace-needed \
> +      libffmpeg.so \
> +      "$out/opt/wechat/RadiumWMPF/runtime/libffmpeg.so" \
> +      "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx"
> +
> +    wrapProgramShell "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx" \
> +      --run '
> +        if [ -n "''${WAYLAND_DISPLAY:-}" ] || [ "''${XDG_SESSION_TYPE:-}" = wayland ]; then

Oh, I forgot. Yes, I think it should.
