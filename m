From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: opening file chooser leads to crash
Date: Wed, 19 Nov 2025 23:50:59 +0000
Message-ID: <463016.c3555110248@nixpkgs.nixlore.dev>
In-Reply-To: <463016@nixpkgs.nixlore.dev>
References: <463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463016#issuecomment-3555110248
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These findings seem to align with https://github.com/NixOS/nixpkgs/issues/463087#issuecomment-3553441596. I patched it with:

```nix
environment.sessionVariables.XDG_DATA_DIRS = [ "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" ];
```
