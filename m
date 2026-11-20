From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lomiri,lomiri-qt6}.qqc2-suru-style: 0.20260619 -> 0.20261113
Date: Fri, 20 Nov 2026 19:55:04 +0000
Message-ID: <590853.rc4647015754@nixpkgs.nixlore.dev>
In-Reply-To: <590853.rc4646781785@nixpkgs.nixlore.dev>
References: <590853@nixpkgs.nixlore.dev> <590853.rc4646781785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590853#discussion_r4647015754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
> @@ -13,6 +13,7 @@
>    qtquickcontrols2 ? null,
>  
>    # Qt6-only
> +  morph-browser ? null,
>    qt5compat ? null,

Do you have a suggestion for how else to handle this? `lomiri-qt6` scope has `morph-browser`, `lomiri` scope dropped it due to insecure `qtwebengine`. `qqc2-suru-style` needs to be in both scopes.

Drop the `? null` in the derivations and explicitly add a mess of i.e. `morph-browser = null;` in the `callPackage` calls of the scopes?

Just "this bad" without any advice on how to do it better is really not helpful… :/
