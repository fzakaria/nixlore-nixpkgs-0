From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: fix panic on wayland
Date: Wed, 05 Nov 2025 19:36:30 +0000
Message-ID: <458641.c3492992276@nixpkgs.nixlore.dev>
In-Reply-To: <458641@nixpkgs.nixlore.dev>
References: <458641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458641#issuecomment-3492992276
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you suggesting that it's better to set RPATH instead? It doesn't work, we already do it, see line 115. Airshipper downloads binaries at runtime and then runs them right after. Setting RPATH only affects airshipper, not those binaries. `LD_LIBRARY_PATH` works because env vars propagate.
