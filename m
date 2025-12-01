From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Mon, 01 Dec 2025 13:06:34 +0000
Message-ID: <465581.c3596461618@nixpkgs.nixlore.dev>
In-Reply-To: <465581@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#issuecomment-3596461618
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents on the approach taken here:
1. This is basically a workaround for nix not being a support package manager by `supermin`
2. This workaround deviates from the upstream project by not using their image build for the appliance `initrd` and `rootfs`
	- this PR's initrd will be quite a bit larger 
	- this PR's rootfs will be not be ext2 like upstream (instead be ext4)
	- this PR's rootfs will not run upstream init/pid0 in the rootfs
		- easy to miss changes that are made there
	- this PR's rootfs will run full systemd
		- my testing in the past also shown this increases appliance boot time by at least 1s
	- `guestfsd` expects all appliance binaries to be in FSH layout

Long term I sill hope somebody adds nix support to `supermin` or equally a no-op package manager that copies host files into the appliance rootfs. 

I went the no-op package manager (though I had to prend to be `pacman`) route and creating FHS NixOS appliance [already in the past and that did work out fine. ](https://gist.github.com/lukts30/cc207590324149229741f58ae112fedd)

I still plan to test this PR proper but wanted to leave these comments for now.
