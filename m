From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: build with 1.25 no longer static for aarch64-linux
Date: Tue, 03 Nov 2026 19:10:43 +0000
Message-ID: <465283.c6613065517@nixpkgs.nixlore.dev>
In-Reply-To: <465283@nixpkgs.nixlore.dev>
References: <465283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465283#issuecomment-6613065517
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, removing `GO_EXTLINK_ENABLED` fixes this for the `CGO_ENABLED=0` case. Presumably forcing Go to use the external linker when cross-compiling means that it always gets dynamically loaded, while the internal linker is smart enough to not do that. Doesn't change things for `CGO_ENABLED=1` though.
