From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Fri, 08 May 2026 17:45:01 +0000
Message-ID: <517777.c4408618525@nixpkgs.nixlore.dev>
In-Reply-To: <517777@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#issuecomment-4408618525
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so after rebuilding this patch on GNOME I am running into an unrelated failure about a gnome-tecla patch that may be outdated. GNOME used to do this:

```javascript
Util.spawn(['tecla']);
```

which we patched to

```javascript
Util.spawn(['@tecla@']);
```

https://github.com/NixOS/nixpkgs/pull/517777/changes#diff-7599d9270d69fe3616b5323e252158c9e9f3168a52942e98cd2cdfba1796cb25L34

50.1 now does this:

```javascript
Shell.AppSystem.get_default().lookup_app('org.gnome.Tecla.desktop');
```

https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/50.1/js/ui/status/keyboard.js?ref_type=tags#L1178

I think the old patch is no longer needed.

Added as a separate commit.
