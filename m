From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: 10.3.2 -> 10.5.2
Date: Thu, 12 Nov 2026 09:21:20 +0000
Message-ID: <562813.c6819731060@nixpkgs.nixlore.dev>
In-Reply-To: <562813@nixpkgs.nixlore.dev>
References: <562813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562813#issuecomment-6819731060
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this PR after rebasing it locally, and one change I could see is that unprivileged users cannot query dhcpcd. This fixes CVE-2026-56117 for sure, but anyone with scripts or status bars depending on this behaviour will be affected. It doesn't affect any nixos-specific behaviour as far as I could tell. I think adding a message to the module might be worth it.
