From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: fix dir name collision
Date: Mon, 29 Sep 2025 23:59:46 +0000
Message-ID: <447298.c3349438575@nixpkgs.nixlore.dev>
In-Reply-To: <447298@nixpkgs.nixlore.dev>
References: <447298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447298#issuecomment-3349438575
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this out with trial and error. My first naive approach was to just skip duplicate dirs, but that caused the second dependency to try to download the dependency, which of course fails. So then I tried to just suffix the dir. For some reason, cargo seems to find the dependency and does not complain or want to download the second dependency with a different source. I'll dig into the docs and source code to try to figure out why this seems to work. If you could point me to how to do test this I would be glad to do that I've never used cargo, so I'm not that familiar with the toolchain.
