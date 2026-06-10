From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 06:19:12 +0000
Message-ID: <530106.r4465086534@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#pullrequestreview-4465086534
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the COSMIC module:

```diff
-      enablePkexecWrapper = true;
+      # pkexec requires setting values of at least `XDG_RUNTIME_DIR` and `WAYLAND_DISPLAY`
+      # and these values are not sourced automatically on wayland-only sessions
+      # this can only be handled manually, AFAIK, like so:
+      # `env XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR WAYLAND_DISPLAY=$WAYLAND_DISPLAY pkexec $args`
+      # xwayland is the default, and a wayland-only session is an opt-in
+      # therefore, if the user has opted out of xwayland, let the user explicitly handle this
+      enablePkexecWrapper = lib.mkDefault cfg.xwayland.enable;
```
