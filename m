From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.jeepney installCheck fails on darwin: dbus-run-session / DBUS_LAUNCHD_SESSION_BUS_SOCKET
Date: Thu, 26 Feb 2026 22:10:34 +0000
Message-ID: <493775.c3969526444@nixpkgs.nixlore.dev>
In-Reply-To: <493775@nixpkgs.nixlore.dev>
References: <493775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493775#issuecomment-3969526444
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary fix until the PR https://github.com/NixOS/nixpkgs/pull/493943 lands:

```nix
  nixpkgs.overlays = [
    (_f: p: {
      yt-dlp = p.yt-dlp.overridePythonAttrs (o: {
        # don't use gnome keyring
        dependencies = (
          __filter (
            p:
            !(__elem p.pname [
              "cffi"
              "secretstorage"
            ])
          ) o.dependencies
        );
      });
    })
  ];
```
