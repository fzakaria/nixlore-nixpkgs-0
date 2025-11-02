From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: build with JIT support
Date: Sun, 02 Nov 2025 18:46:17 +0000
Message-ID: <446749.c3478182845@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749#issuecomment-3478182845
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I was able to reproduce the issue and resolved it with the use of overlays. During the build process, any dependency from buildPackages (pkgsBuildHost) will depend on the NoJIT variant. I also decided not to enable JIT in minimal builds as it felt like wrong default behavior (although there are no conflicts in doing so).
