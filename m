From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Fri, 18 Sep 2026 22:44:27 +0000
Message-ID: <535029.c5737072260@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5737072260
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirming @khaneliman's findings, both are correct, and the gtest one is my fault. My suggestion was based on upstream master, where gtest was removed entirely after the tests moved to Qt::Test; v1.26.0 still configures legacytests , which FetchContent-googletests at configure time, so it needs to be an unconditional buildInput as shown.

Done.

> On the xkeyboard_config substitution — agreed, it should be restored. In the upstream flake it's gated lib.optionalString stdenv.hostPlatform.isLinux , which is the right shape here.

Re-added.

> 
> On the SecureUtils.cpp thread: no action needed. QFile::filesystemFileName() was only introduced upstream post-1.26.0 (the fix for #9764); v1.26.0 uses path.toStdString() , so the substitution isn't applicable here and upstream doesn't need to change anything — the non-latin concern is Windows-specific and this package is unix-only. If a future bump includes filesystemFileName , current nixpkgs qtbase appears to have cxx17_filesystem enabled anyway, so it likely still won't be needed.

So just to clarify, we can drop the `SecureUtils.cpp` sub, or we need it?
