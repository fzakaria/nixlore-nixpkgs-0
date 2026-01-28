From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: add eap tests
Date: Wed, 28 Jan 2026 20:52:56 +0000
Message-ID: <484773.rc2738561164@nixpkgs.nixlore.dev>
In-Reply-To: <484773.rc2737745048@nixpkgs.nixlore.dev>
References: <484773@nixpkgs.nixlore.dev> <484773.rc2737745048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484773#discussion_r2738561164
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -180,6 +179,102 @@ let
> [...]
> +                client-cert = toBase64Blob ./assets/eap/client1.cert;
> +                private-key = toBase64Blob ./assets/eap/client1.key;
> +                private-key-password-flags = "4";
> +              };
> +            };
> +            networking.wireless = {
> +              # it is a bit unfortunate that wpa-supplicant is equated with
> +              # `wireless` when it also works for wired connections

I didn't even know about this module. Since this runs as `root`, at least the special name `DBUS` (see documentation) instance is broken as it cannot reserve the name due to patched wpa_supplicant:

```
dbus: Could not request service name: org.freedesktop.DBus.Error.AccessDenied Connection ":1.4" is not allowed to own the service "fi.w1.wpa_supplicant1" due to security policies in the configuration file
client # [    8.400805] wpa_supplicant[708]: Failed to initialize wpa_supplicant
```

The whole module seems redundant to me and just another way to configure wpa_supplicant, `networking.wireless` ~= `networking.supplicant`. However the `networking.wireless` module is more refined.
Neither `networking.wireless` nor `networking.supplicant` is especially for `wireless` or `wired` 802.1x / EAP even their names suggest it.
tbh, I rather stick with `networking.wireless` here as this probably more widely used, esp. together with NetworkManager
