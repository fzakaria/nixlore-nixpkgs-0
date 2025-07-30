From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 09:52:04 +0000
Message-ID: <429554.r3070696951@nixpkgs.nixlore.dev>
In-Reply-To: <429554@nixpkgs.nixlore.dev>
References: <429554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429554#pullrequestreview-3070696951
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huge thanks for finding this!

It starts to make sense for me too, the biggest mystery was why it worked on my main machine (which uses btrfs, supporting copy on write), but not on my VM (which uses ext4, pnpm would fall back to hard linking)

This looks good, but running `nixpkgs-review` wouldn't hurt

I only tested this with the `typespec` package, build fine on my VM :)

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
