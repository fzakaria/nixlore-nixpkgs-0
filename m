From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/azure-image: disk images apparently corrupted by additionalSpace
Date: Wed, 18 Nov 2026 20:31:10 +0000
Message-ID: <516860.c6990758031@nixpkgs.nixlore.dev>
In-Reply-To: <516860@nixpkgs.nixlore.dev>
References: <516860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516860#issuecomment-6990758031
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came across my radar. A few thoughts:
1. Indeed, generally, truncating a VHD and naively uploading it is bad. Not only does the footer need to be there, there are alignment requirements for Azure.
1. It's possible that various azure helpers/clis might adjust the VHD before upload (`Add-AzVHD`, possibly does this).
1. Google's AI answer recommend that `qemu-img` would be a better way to resize the image after building.
