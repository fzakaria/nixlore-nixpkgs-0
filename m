From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blueman: remove duplicate `ExecStart`
Date: Mon, 04 May 2026 03:58:25 +0000
Message-ID: <516323.patch.71ad6d25d152@nixpkgs.nixlore.dev>
In-Reply-To: <516323@nixpkgs.nixlore.dev>
References: <516323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516323/commits/71ad6d25d152d450fb727a4cdf266946ffe59a2f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already an `ExecStart` in the upstream systemd unit:

```console
$ grep ExecStart $(nix-build -A blueman)/lib/systemd/user/blueman-applet.service
ExecStart=/nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6/bin/blueman-applet
```

Putting an `ExecStart` here results in an override file with an
ExecStart, which systemd treats as *two* `ExecStart`:

```
systemd[1707]: blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
```

I don't know how this ever worked. Did it?
---
 nixos/modules/services/desktops/blueman.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 8f62dc6b05ae..a0ceddfddd5d 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -36,7 +36,6 @@ in
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.blueman}/bin/blueman-applet";
         Restart = "on-failure";
       };
     };
