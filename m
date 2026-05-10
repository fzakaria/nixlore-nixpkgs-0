From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 13:48:30 +0000
Message-ID: <518611.c4415444912@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#issuecomment-4415444912
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason you shouldn't depend on Mesa is because it's only one of multiple graphics driver providers that could be available on a given system. It is also a common target for overlays, so depending on it directly incurs unnecessary rebuilds. If Playwright doesn't work without a graphics driver, then one should be provided by the system, not this kind of wrapper.
