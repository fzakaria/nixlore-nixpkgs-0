From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 22:40:05 +0000
Message-ID: <306159.c2075965414@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-2075965414
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shinyzenith one thing i don't quite understand is the role of polkit in swhkd.  it seems like some sort of setuid wrapper, as is obviously required due to wayland's lack of a global keybind system.  however, it seems to be doing something extra beyond just changing users, as simply running `swhkd` as root will lead to an error mentioning pkexec.

setuid security generally doesn't work as well on nixos, due to the nature of the nix store.  i think the most ideomatic way to handle this in nixos would be simply using a systemd system service.

nixos pkexec seems to always prompt for a password unless run as root, so for now i'm just testing the whole module by running `pkexec swhkd` as root.
