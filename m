From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Fri, 27 Nov 2026 01:16:12 +0000
Message-ID: <585391.c7207152127@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7207152127
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you'd rather maintain two lists manually, then we can just drop this PR, but then you need to be aware that when we merge the dbus refactor soon, you need to make sure that new packages with dbus config files, or existing ones that get new dbus config files, need to manually be added to `dbus.packages`, and ones that are removed from gnome packages or drop their dbus config need to be removed from `dbus.packages`.

IIUC that this is really only needed for dbus _system_ services/policies, I don't think this is currently worth it for `gnome.nix` if `gnome.nix` only uses packages that exclusively provide session services. ("Worth it" also because imho the proposed changes come at the cost of readability because package lists that we normally compare to upstream are being pulled apart.) Of course we can always change this in the future if needed. But also, given that we already pretty closely review upstream changes on GNOME updates, a new system service/policy wouldn't be super easy to miss.

So for now, I'd say we don't need this. (I do believe https://github.com/NixOS/nixpkgs/pull/573943 is a nice improvement though, so thanks for taking care of that!)

@NixOS/gnome What do you think?
