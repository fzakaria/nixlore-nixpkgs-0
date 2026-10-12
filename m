From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Mon, 12 Oct 2026 07:52:31 +0000
Message-ID: <560225.rc4245752759@nixpkgs.nixlore.dev>
In-Reply-To: <560225@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4245752759
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/wrapper.bash b/pkgs/by-name/we/wechat/wrapper.bash
> @@ -0,0 +1,62 @@
> [...]
> +    export QT_QPA_PLATFORM=xcb
> +  fi
> +fi
> +
> +case "$QT_QPA_PLATFORM" in
> +  wayland*)
> +    # The bundled Qt needs text-input-v3 under native Wayland.
> +    export QT_IM_MODULE="${QT_IM_MODULE-text-input-unstable-v3}"

It seems that `text-input-unstable-v3` has some issues on KDE. Gentoo previously added support for it but later reverted the change.

https://gpo.zugaina.org/net-im/wechat/ChangeLog


Original (Chinese):

> 回退 `QT_IM_MODULE=text-input-unstable-v3`。该赋值是无条件的，会覆盖用户自己设置的输入法模块，且三种情况都比不设更坏：
>
> - fcitx5 下 Wayland text-input-v3 候选窗位置偏移
> - `QT_QPA_PLATFORM=wayland;xcb` 回退到 xcb 时输入法完全失效，进程随即退出并写入 crashinfo
> - ibus 用户原本正常，同样被覆盖
>
> 不设该变量时，bundle 的 Qt 5.15.14 走 compositor 的 `zwp_text_input_v2`，输入法可用且不偏移。KDE Wayland + fcitx5 实测

English translation:

> Revert `QT_IM_MODULE=text-input-unstable-v3`.
>
> This assignment is unconditional and overrides the user's existing input method configuration, causing regressions in all three scenarios:
>
> - fcitx5: The candidate window is incorrectly positioned under Wayland's text-input-v3 protocol.
> - `QT_QPA_PLATFORM=wayland;xcb`: When falling back to XCB, the input method stops working entirely, and the process subsequently exits and writes crash information.
> - ibus: Users with previously working input methods are also affected because their configuration is overridden.
>
> Without this environment variable, the bundled Qt 5.15.14 uses the compositor's `zwp_text_input_v2` protocol, allowing the input method to work correctly without candidate window positioning issues.
>
> Tested on KDE Wayland with fcitx5.
