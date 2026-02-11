From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Wed, 11 Feb 2026 02:09:07 +0000
Message-ID: <485380.rc2791113588@nixpkgs.nixlore.dev>
In-Reply-To: <485380.rc2785415537@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.rc2785415537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2791113588
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh

I agree that this needs to become `-I` on the Swift side (because Swift 5.10 doesn't yet support newer Swifts' `-Isystem` flag), but is there a reason to transform it into `-isystem` instead of just adding another case alongside `-isystem | -idirafter` in the match arm? It seems like the wrapped Clang does still support `-cxx-isystem`.

(I'm building Swift and will build the cxx-interop-test to verify that this still works, but given that this flag is passed directly to Clang I imagine it should work)
