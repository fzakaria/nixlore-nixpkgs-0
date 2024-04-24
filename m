From: "Shinyzenith" <Shinyzenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 23:04:43 +0000
Message-ID: <306159.c2076005665@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-2076005665
X-GitHub-Login: Shinyzenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Shinyzenith one thing i don't quite understand is the role of polkit in swhkd. it seems like some sort of setuid wrapper, as is obviously required due to wayland's lack of a global keybind system. however, it seems to be doing something extra beyond just changing users, as simply running `swhkd` as root will lead to an error mentioning pkexec.

We are using polkit to retain some user related information such as invoking UID to avoid some CVE's which previously plagued us.

Just FYI as part of our GSoC program, we do have a student who has been looking into ways to better our privilege escalation system while making the process much easier for users. I totally get your concerns 🤝.

> setuid security generally doesn't work as well on nixos, due to the nature of the nix store. i think the most ideomatic way to handle this in nixos would be simply using a systemd system service.

I wasn't aware of this.. I usually try to keep my code init system independent however I'd be more than happy to add some conditional build flags to enable this for you.

> nixos pkexec seems to always prompt for a password unless run as root, so for now i'm just testing the whole module by running `pkexec swhkd` as root.

Yeah this does not sound good. I would hold off on the PR in this case -- the entire role of polkicykit file is so users can spawn the daemon in their window managers rc files without the need for a pkexec prompt while retaining invoking uid info -- Forcing this interaction in root space defeats the point.
