From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] apache-orc: 2.2.1 -> 2.3.0, fix build with protobuf 34
Date: Sun, 15 Mar 2026 00:01:51 +0000
Message-ID: <499475.c4061740345@nixpkgs.nixlore.dev>
In-Reply-To: <499475@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475#issuecomment-4061740345
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this fixed the build on Linux, but not on Darwin. I can't fix this because I don't have access to a Darwin machine, but here are the logs in case someone can: https://hydra.nixos.org/build/324063460

If we don't want to play this cat-and-mouse game of squashing Protobuf `[[nodiscard]]` errors, we can just downgrade this error to a warning or stop building with `STOP_BUILD_ON_WARNING` set to true.

(Note: I've just mentioned the Protobuf issue on the upstream upgrade PR: https://github.com/apache/orc/pull/2564#issuecomment-4061756699. I don't expect it to turn into a fix immediately, though.)
