From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.6.7 -> 10.0.0
Date: Fri, 19 Sep 2025 12:58:23 +0000
Message-ID: <444168.c3312103733@nixpkgs.nixlore.dev>
In-Reply-To: <444168@nixpkgs.nixlore.dev>
References: <444168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444168#issuecomment-3312103733
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be careful with backporting as this is a breaking release. I think 25.05 should just be stuck on 9.x.

GPT embedding is no longer possible, I think that we should check in the NixOS module that if `boot.loader.limine.biosDevice` isn't `nodev` then `partitionIndex` shouldn't be null.

or we could make a feature request in Limine so that if partition index isn't specified, then the installer tries to discover one. I think grub-install does that already?
