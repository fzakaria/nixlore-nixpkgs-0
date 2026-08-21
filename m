From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Fri, 21 Aug 2026 21:55:44 +0000
Message-ID: <490431.c5375819056@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-5375819056
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another datapoint:

With this configuration:
```
services.displayManager.gdm.enable = true;
services.xserver.desktopManager.xfce.enable = true;
```
gdm-50.2 fails with ```Gdm: GdmDisplay: Session never registered.``` Rolling back to gdm-49.2 starts xfce successfully.

Removing gdm with this configuration:
```
services.xserver.desktopManager.xfce.enable = true;
```
The display manager defaults to lightdm, which starts xfce successfully.
