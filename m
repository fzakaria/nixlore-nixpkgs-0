From: "parkuman" <parkuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich-public-proxy: add publicBaseUrl option
Date: Wed, 04 Nov 2026 22:13:05 +0000
Message-ID: <582449.c6643462619@nixpkgs.nixlore.dev>
In-Reply-To: <582449@nixpkgs.nixlore.dev>
References: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449#issuecomment-6643462619
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jaculabilis 

I ran this end-to-end in a VM and found two runtime issues I didn't catch before.

The main one was a thumbnail generation race I wasn't aware of. Immich generates thumnails async and IPP only shows images if they have a thumbnail generated. I updated the test to wait until it actually sees images in IPP before trying to do the assertion and it seems to have fixed that issue. I also lowered the cache TTL on IPP's side so it isn't polling for nearly two minutes waiting for the cache to expire for the thumbs to appear from Immich.

I just verified these fixes locally on my Linux machine. I realize I hadn't run the VM test before the first push -should have caught these earlier, thanks for the patience!
