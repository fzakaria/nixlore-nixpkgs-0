From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gst_all_1.gst-rtsp-server: refactor package
Date: Sat, 12 Sep 2026 07:16:41 +0000
Message-ID: <554253.rc3995507553@nixpkgs.nixlore.dev>
In-Reply-To: <554253.patch.237ab0afa622@nixpkgs.nixlore.dev>
References: <554253@nixpkgs.nixlore.dev> <554253.patch.237ab0afa622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554253#discussion_r3995507553
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
> @@ -81,8 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.lgpl2Plus;
>      platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ bkchr ];
> +    maintainers = with lib.maintainers; [
> +      bkchr
> +      tmarkus
> +    ];
>    };

Currently meson complains if introspection is disabled but documentation is enabled. We might want to document this (suggestion not alphabetically inserted because github doesn't let me set a review comment above `description`):
```suggestion
    broken = !(enableDocumentation -> withIntrospection);
  };
```

Because:
```
docs/meson.build:23:8: ERROR: Problem encountered: Documentation enabled but introspection not built.
```

Tested with:
```
nix-build -E 'with import ./. {}; pkgs.gst_all_1.gst-rtsp-server.override { withIntrospection = false; }'
```

This also indirectly means the condition on `enableDocumentation` is stronger than the condition on `withIntrospection`, but that may be fine.
