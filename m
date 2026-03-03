From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: 1.1.07 -> 1.1.10
Date: Tue, 03 Mar 2026 14:45:35 +0000
Message-ID: <474908.c3991553619@nixpkgs.nixlore.dev>
In-Reply-To: <474908@nixpkgs.nixlore.dev>
References: <474908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474908#issuecomment-3991553619
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response; it's the patch I deleted this update that's breaking ventoy. When I was updating ventoy, the patch wasn't applying correctly, and assuming it was just affecting 1.0.81 (because of the diff file paths), I removed it.

To make it worse, I had busybox installed on my system so I wasn't seeing any problems with ash once I had built ventoy, since ash is a utility included in busybox. 

So I decided to test if busybox was the problem using [devbox](https://github.com/jetify-com/devbox). I uninstalled busybox from configuration.nix, and installed ventoy 1.1.07, it didn't have any issues. So busybox - the package included as binary blobs in ventoy - was working in previous versions that included the patch.

I'll open a PR to fix this once I update the patch. Using `nix-shell -p busybox` **might** temporarily fix this too.
