From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam-unwrapped: mark broken on darwin
Date: Thu, 26 Nov 2026 09:42:57 +0000
Message-ID: <593099.c7188373054@nixpkgs.nixlore.dev>
In-Reply-To: <593099@nixpkgs.nixlore.dev>
References: <593099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593099#issuecomment-7188373054
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use `meta.broken = stdenv.hostPlatform.isDarwin` here and keep the existing `meta.platforms`? That would disable the package on Darwin by default while letting anyone working on a fix opt in with `allowBroken`. I verified that both `openfoam-unwrapped` and `openfoam` evaluate on `aarch64-darwin` with that setting.
