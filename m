From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Mon, 08 Sep 2025 18:30:41 +0000
Message-ID: <438621.c3267446023@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#issuecomment-3267446023
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  (Only did for ncdu) `nativeBuildInputs = [ zig_*.hook ];` oops splicing footgun [Package sets within derivations (i.e. `python3.pkgs`) are not spliced #211340](https://github.com/NixOS/nixpkgs/issues/211340), need to change all of those to `pkgsBuildHost.zig_*.hook`

Could you explicitly splice this instead? Splicing is evil, but it seems better for the obvious thing to work properly. The alternative would be to move the hooks to the top level, I suppose.
