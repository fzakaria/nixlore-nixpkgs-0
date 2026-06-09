From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Tue, 09 Jun 2026 13:08:54 +0000
Message-ID: <523828.rc3380840038@nixpkgs.nixlore.dev>
In-Reply-To: <523828.rc3375714112@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev> <523828.rc3375714112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#discussion_r3380840038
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

I am using KDE Plasma 6. Just tested again, I was able to reproduce the issue reliably. Without `glib-networking` I only see a blank screen, with it I get the QR login and notification permission prompt. I made sure to clear the cache by deleting `~/.local/share/karere` inbetween runs.

I have also confirmed this by reviewing the debug logs using `G_MESSAGES_DEBUG=all karere`:

Without `glib-networking`:
  - `Found default implementation dummy (GDummyTlsBackend) for 'gio-tls-backend'`
  - `GDummyProxyResolver` for proxy
  - After that, only repeated TCP connect/disconnect retries, no further progress, karere stays blank

With `glib-networking`:
  - `Found default implementation gnutls (GTlsBackendGnutls) for 'gio-tls-backend'`
  - `Found default implementation libproxy (GLibproxyResolver) for 'gio-proxy-resolver'`
  - After the first successful TLS connection, immediately starts resolving and connecting to static.whatsapp.net, page actually loads

Looking at the Gnome sources, `GDummyTlsBackend` is just a simple no-op default implementation, which cant actually do TLS. The real stack is provided by `glib-networking` with the GnuTLS module `GTlsBackendGnutls`. 

It is quite possible that this module is already registered system-wide somehow on Gnome (No idea how this happens on NixOS). However, on non-Gnome systems, it is evidently still needed.
