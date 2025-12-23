From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Tue, 23 Dec 2025 17:19:20 +0000
Message-ID: <457987.c3687402250@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3687402250
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I'm quite late to the party, but I'm a bit wary of maintaining this… The `encoding.xml` file is not documented anywhere, so to me it seems like an implementation detail of Jellyfin, and isn't guaranteed in any way to be forward compatible.

This means that on each new release of Jellyfin, we'd have to go to the source code, see if there's breaking change in the way `encoding.xml`, and report those breaking changes in the NixOs module. This also means that since the file isn't guaranteed to be compatible between minor releases, we may be forced to make breaking changes to the NixOS module even for minor releases.

Don't get me wrong, the PR looks great, and the NixOS test looks amazing, but without upstream guarantees on the stability of `encoding.xml`, I'm quite scared of people using those options, just to see their server not working after a minor upgrade, and us having to handle it.
