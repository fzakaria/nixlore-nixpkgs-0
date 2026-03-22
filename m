From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-network-displays: Missing glib-networking dependency?
Date: Sun, 22 Mar 2026 10:56:24 +0000
Message-ID: <502092.c4105998632@nixpkgs.nixlore.dev>
In-Reply-To: <502092@nixpkgs.nixlore.dev>
References: <502092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502092#issuecomment-4105998632
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChandlerSwift TBH I don't actively use `gnome-network-displays`, I only packaged it since I thought it'd be nice addition to Nixpkgs and I wanted to check on it. Hence, thanks for reporting. Could you check if this simple patch helps you?

```diff
diff --git i/pkgs/by-name/gn/gnome-network-displays/package.nix w/pkgs/by-name/gn/gnome-network-displays/package.nix
index 9e3ec5c16c23..e8b6ef03ce63 100644
--- i/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ w/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -19,6 +19,7 @@
   glib,
   networkmanager,
   json-glib,
+  glib-networking,
   libadwaita,
   libportal-gtk4,
   libpulseaudio,
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     networkmanager
     json-glib
+    glib-networking
     libadwaita
     libportal-gtk4
     libpulseaudio
```

I don't see any real difference in the build log, but still it is worth the trial.
