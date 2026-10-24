From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 17:34:41 +0000
Message-ID: <572133.c6387375731@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6387375731
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use pkgsCross, just you cannot have it in the hydra evaluation path. So having a wrapper that adds cross-compilers that is built via some combinator in passthru would be alright.

The other option is that rather than doing that, you just have it built for the current nixpkgs target. Then to use it, you would do something like `pkgsCross.aarch64.buildPackages.microkit-sdk`.
