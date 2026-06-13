From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-image: conflicting with container runtime's resolv.conf
Date: Sat, 13 Jun 2026 12:52:35 +0000
Message-ID: <528965.rc3407978412@nixpkgs.nixlore.dev>
In-Reply-To: <528965.rc3407945317@nixpkgs.nixlore.dev>
References: <528965@nixpkgs.nixlore.dev> <528965.rc3407945317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528965#discussion_r3407978412
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-image.nix b/nixos/modules/virtualisation/docker-image.nix

Thanks for the review. On the mkForce point — you are right, both options should use lib.mkForce to prevent conflicts with other modules or user config that may set these to true.

On the justification: Docker bind-mounts /etc/resolv.conf at container runtime and uses its own embedded DNS server for resolution. The resolvconf service must not manage the file or it will conflict with Docker. Using resolvconf.extraOptions does not help because the service still owns the file, whereas Docker expects full control.

The nixos/podman module does not need this because Podman uses its own internal DNS stack (aardvark-dns) with dns_enabled in its network config, and does not overwrite /etc/resolv.conf the same way Docker does.

I have also updated the commit message and inlined the explanation into the code comments.
