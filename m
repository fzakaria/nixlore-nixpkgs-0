From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtbase - materialgram & telegram-desktop & more packages on darwin
Date: Fri, 24 Oct 2025 17:46:05 +0000
Message-ID: <455059.c3444242442@nixpkgs.nixlore.dev>
In-Reply-To: <455059@nixpkgs.nixlore.dev>
References: <455059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455059#issuecomment-3444242442
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtbase` is unable to find Network.framework during configurePhase. This is especially odd because it appears to be able to find CFNetwork.framework, and it looks for both in the same way. I was able to get `qtbase` building by patching a CMake file to unconditionally add `-framework Network` instead of trying to find the framework, but obviously the ideal solution is to figure out why CMake can't find the framework in the first place. I'll be working on this some more later today (more details will be in the nix on macOS matrix room)
