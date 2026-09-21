From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 21 Sep 2026 20:58:22 +0000
Message-ID: <565635.c5767416516@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-5767416516
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed another commit which modifies buildGoModule to resolve the build failure. Previously GOOS and GOARCH were inherited from Go, which meant that Go was always told to compile for the platform it was built for with the first commit. Now it's told to compile for the platform we're building for, which obviously makes more sense.

If we didn't want to do this for whatever reason, we could also just override it in the package itself via a `preBuild` phase.
