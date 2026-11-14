From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_18: fix build by pinning Go 1.26
Date: Sat, 14 Nov 2026 20:46:19 +0000
Message-ID: <585741.c6883960489@nixpkgs.nixlore.dev>
In-Reply-To: <585741@nixpkgs.nixlore.dev>
References: <585741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585741#issuecomment-6883960489
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, different error.
Linux: `github.com/gravitational/teleport/lib/srv/desktop/rdp/rdpclient: invalid flag in #cgo LDFLAGS: -l:librdp_client.a (see https://go.dev/s/invalidflag)`
Darwin: `github.com/gravitational/teleport/lib/srv/desktop/rdp/rdpclient: disallowed LTO section __LLVM,__bitcode in #cgo LDFLAGS: /nix/var/nix/builds/nix-77392-2929955181/source/lib/librdp_client.a`

This is due to our patch https://github.com/NixOS/nixpkgs/blob/7e8db5ec21183cbeab90ccad24d10e118cc7dc62/pkgs/build-support/teleport/rdpclient.patch.
That was written before I started maintaining teleport and I do not know enough around Go and Rust to be able to fix that.
