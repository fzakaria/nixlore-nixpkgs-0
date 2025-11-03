From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Mon, 03 Nov 2025 18:17:16 +0000
Message-ID: <456953.c3481884035@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3481884035
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not great for us to lose ASLR for go processes where having a dependency on the elf interpreter isn't a problem though, which will be the vast majority :c

We could turn it off just when CGO is off, would need a tweak to how this is set up right now since it's applied via patch. Would that be the best option for getting mitigation in most cases without breaking people relying on standalone binaries?
