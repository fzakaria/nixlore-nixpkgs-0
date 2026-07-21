From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Tue, 21 Jul 2026 02:39:17 +0000
Message-ID: <541557.c5029577301@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-5029577301
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I didn't realize I had sandboxing disabled. This looks like the problem [rules_cc.patch](https://github.com/NixOS/nixpkgs/blob/99f0fe13bba09ed48ef760e474b3f063695b574b/pkgs/by-name/ba/bazel_9/patches/rules_cc.patch) is meant to address in Bazel 9's derivation, but I was unsuccessful in trying to quickly monkey patch this to see if it would work. Even if so, I question if the juice is worth the squeeze—especially if it would require a patch to Bazel 7 itself.

Maybe we just mark `__noChroot = stdenv.hostPlatform.isDarwin` or leave this broken in the sandbox? I'm not thrilled with that but having Verible build with no sandbox is strictly an improvement over the current situation.
