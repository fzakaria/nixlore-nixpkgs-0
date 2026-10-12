From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Mon, 12 Oct 2026 08:33:41 +0000
Message-ID: <560225.rc4246053614@nixpkgs.nixlore.dev>
In-Reply-To: <560225.rc4245752759@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev> <560225.rc4245752759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4246053614
X-GitHub-Login: definfo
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

~~It seems that Wayland compositors behave differently on this problem. Hyprland and Niri work well with `QT_IM_MODULE=text-input-unstable-v3` (zwp_text_input_v3), and `unset QT_IM_MODULE` under native Wayland will completely disable input method in Wechat :worried:~~

~~IMO this could be a KDE bug, whatever we might wait if other distros report similar issues.~~

EDIT: This is NOT a compositor-side issue.

The only issue found is that, under text-input-v3 protocol, IME doesn't work correctly in emoji panel's search box:
- KWin: incomplete preedits are commited prematurely;
- Niri: selected candidate text leaks into the underlying conversation chatbox.

The bundled Qt 5 supports both text-input-v2 and text-input-v3. However, only a few Wayland compositors implement zwp_text_input_manager_v2, but most have v3. Given that the broken search box is a minor issue, and can be circumvented by copy-pasting from elsewhere, we might proceed with v3, or wait until upstream fixes it (IMO rather hopeless).
