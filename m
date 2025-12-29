From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay with hardened profile: failed to mount /run/nixos-etc-metadata
Date: Mon, 29 Dec 2025 14:39:25 +0000
Message-ID: <474942.c3696703689@nixpkgs.nixlore.dev>
In-Reply-To: <474942@nixpkgs.nixlore.dev>
References: <474942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474942#issuecomment-3696703689
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, you're using the hardened profile, that changes everything. Many things will probably not work out of the box with that profile enabled (as explained in the comment on top of the file).

We might want to include erofs in the blacklisted modules there only when things like etc overlay are not enabled. Or simply remove it from that list.
