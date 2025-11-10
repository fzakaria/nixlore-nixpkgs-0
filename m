From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-{single,multi}-disk-zfs-image: fix references to kernel modules
Date: Mon, 10 Nov 2025 18:56:14 +0000
Message-ID: <460070.c3513431153@nixpkgs.nixlore.dev>
In-Reply-To: <460070@nixpkgs.nixlore.dev>
References: <460070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460070#issuecomment-3513431153
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27 : I decided to start a build on the side while doing other work, it just ended!

Yeah, you have to declare actual zfs datasets. The way the reproducer currently is, it attempts to write into a `/` which is a tmpfs and thus the the closure doesn't fit since the memory is at 1024M.
