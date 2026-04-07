From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: Fix icon in GNOME dash.
Date: Tue, 07 Apr 2026 01:31:22 +0000
Message-ID: <507248.c4195923165@nixpkgs.nixlore.dev>
In-Reply-To: <507248@nixpkgs.nixlore.dev>
References: <507248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507248#issuecomment-4195923165
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaddyGuthridge are you using Wayland?

On my GNOME 48 Guix System, using Wayland:
```
$ WAYLAND_DEBUG=1 makemkv |& grep app_id
[3053878.127] {Default Queue}  -> xdg_toplevel#25.set_app_id("makemkv")
```
Without this patch applied, instead it looks like:
```
$ WAYLAND_DEBUG=1 /gnu/store/h5qck4r2xg69895av48lqzhzrfma1yh2-makemkv-1.17.7/bin/makemkv |& grep app_id
[3158226.577] {Default Queue}  -> xdg_toplevel#25.set_app_id("")
```
