From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virbr0 always DOWN
Date: Wed, 16 Jul 2025 19:19:50 +0000
Message-ID: <425874.c3079979402@nixpkgs.nixlore.dev>
In-Reply-To: <425874@nixpkgs.nixlore.dev>
References: <425874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425874#issuecomment-3079979402
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same lack of internet in the VM as well after latest update. Turns out it was firewall change?
Doing
```
networking.firewall.trustedInterfaces = [ "virbr0" ];
```
made DHCP work, so the VM finally got an IP and internet access. 

Not sure if it's related to status problem tho. When I start a VM via virt-manager, it sets the virbr0 state to UP and everything works.
