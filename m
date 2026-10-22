From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: standalone version is EOL
Date: Thu, 22 Oct 2026 13:37:38 +0000
Message-ID: <570927.c6342145976@nixpkgs.nixlore.dev>
In-Reply-To: <570927@nixpkgs.nixlore.dev>
References: <570927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570927#issuecomment-6342145976
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive cobbled together a config for my setup that is mostly self-contained (only bit that is missing is programmatic declaration of the podman network for the container - this oneliner;)
`sudo podman network create -d macvlan -o parent=lan(whatever is your lan netdev) uosservernetwork --ipam-driver host-local --gateway 192.168.1.2(replace as necessary) --ip-range 192.168.1.100-192.168.1.200(doesnt really matter) --subnet 192.168.0.0/16(adjust as necessary) --opt mode=bridge(maybe redundant?)`

 (also have some dns config included) at https://github.com/jadewilk/nixos/blob/main/osModules/services/unifi-os/default.nix

Interestingly, I could not get multicast to work across the container when using the bridge - even with `"--add-host=host.docker.internal:host-gateway"` (i think that should have resolved it), so I ended up using a macvlan bridge to give the container its own lan ip - now device discovery works as it should.
