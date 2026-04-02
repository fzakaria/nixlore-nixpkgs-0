From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sway: Added xdg package to sway module
Date: Thu, 02 Apr 2026 07:54:43 +0000
Message-ID: <505372.rc3026500703@nixpkgs.nixlore.dev>
In-Reply-To: <505372.patch.100582aac910@nixpkgs.nixlore.dev>
References: <505372@nixpkgs.nixlore.dev> <505372.patch.100582aac910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505372#discussion_r3026500703
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -184,16 +184,22 @@ in
> [...]
> -          "org.freedesktop.impl.portal.ScreenCast" = "wlr";
> -          "org.freedesktop.impl.portal.Screenshot" = "wlr";
> -          # ignore inhibit bc gtk portal always returns as success,
> -          # despite sway/the wlr portal not having an implementation,
> -          # stopping firefox from using wayland idle-inhibit
> -          "org.freedesktop.impl.portal.Inhibit" = "none";
> +        xdg.portal = {
> +          # Include the portal as a actuall package if its not already installed

```suggestion
          # Include the portal as an actual package if it's not already installed
```

For spelling/grammar nit.

That said, I don't think this comment adds or explains anything nonobvious, it's just noise and should be removed.
