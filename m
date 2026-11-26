From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Thu, 26 Nov 2026 15:12:46 +0000
Message-ID: <585391.c7195944435@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7195944435
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not currently no, we're just establishing the pattern here of having one shared list so that if a new gnome package is added, it's automatically added to dbus too.
If you'd rather maintain two lists manually, then we can just drop this PR, but then you need to be aware that when we merge the dbus refactor soon, you need to make sure that new packages with dbus config files, or existing ones that get new dbus config files, need to manually be added to `dbus.packages`, and ones that are removed from gnome packages or drop their dbus config need to be removed from `dbus.packages`. That's the maintenance churn that the current PR avoids.
