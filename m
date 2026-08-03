From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper changes cause massive build time regressions
Date: Mon, 03 Aug 2026 09:49:19 +0000
Message-ID: <545973.c5164831356@nixpkgs.nixlore.dev>
In-Reply-To: <545973@nixpkgs.nixlore.dev>
References: <545973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545973#issuecomment-5164831356
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's not lix or nix itself that is affected, it's autoconf-style detection of system features. compiling test programs to detect eg whether `sys/poll.h` exists calls the linker, and the linker wrapper runs dozens to hundreds of `realpath` instances in our devshell. meson makes many such checks during its configure phase, resulting in over ten thousand calls to coreutils `realpath`. anything using autoconf-style feature detection with large(ish) input sets (and hence large LDFLAGS) will be affected by this
