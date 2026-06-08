From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Mon, 08 Jun 2026 19:09:35 +0000
Message-ID: <523828.rc3375714112@nixpkgs.nixlore.dev>
In-Reply-To: <523828.patch.3e28a257572d@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev> <523828.patch.3e28a257572d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#discussion_r3375714112
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -2,57 +2,70 @@
> [...]
> -    appstream
>    ];
>  
>    buildInputs = [
> -    gtk4
>      libadwaita
>      webkitgtk_6_0
> -    glib-networking

Why remove `glib-networking` ? This is needed to display the https whatsapp web page, i.e. it provides the TLS implementation. Just relying on the transitive dependency of `webkitgtk_6_0` is not enough, because  `wrapGAppsHook4` only populates `GIO_EXTRA_MODULES` from direct buildInputs, not transitive dependencies.

Without this package the app does not load / work.
