From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 12:41:18 +0000
Message-ID: <449186.c3376719386@nixpkgs.nixlore.dev>
In-Reply-To: <449186@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#issuecomment-3376719386
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm yes, but I don't like how it interacts with `cfg.nginx.recommendedHttpHeaders`. If you have set that to false, then there will be no X-Robots-Tag at all and that should not happen. So that one should be moved out of the condition and right behind the fastcgi_hide_header statement.
