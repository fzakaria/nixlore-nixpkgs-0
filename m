From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Mon, 19 Oct 2026 14:39:07 +0000
Message-ID: <560600.c6269866537@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#issuecomment-6269866537
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jemand771 Yeah, your use of `image.filePath` is the issue here. We don't actually use that in-tree so hadn't run into that. I'll have to think through what we should do here, but my initial inclination is to remove `image` stuff from the metadata file which would break that for you anyway.

Also, I'll note that the new image is `repartImage` not `qemuImage`. Thanks for the reminder that I still need to clean up the old image builder.
