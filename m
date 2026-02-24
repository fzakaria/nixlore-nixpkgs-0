From: "riconnon" <riconnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Tue, 24 Feb 2026 09:26:21 +0000
Message-ID: <456953.c3950304826@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3950304826
X-GitHub-Login: riconnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cottand so this is due to [these lines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.25.nix#L114-L119) which were not reverted in #461615

We're setting `CGO_ENABLED=0` which is then copied to `GO_EXTLINK_ENABLED=0` by this, so `-extldflags=-static` will have no effect because it's not using the external linker.

Unfortunately there now doesn't seem to be a way to disable CGO while retaining external linking.
