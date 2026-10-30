From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 20:56:51 +0000
Message-ID: <580821.rc4428399876@nixpkgs.nixlore.dev>
In-Reply-To: <580821.rc4427694392@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev> <580821.rc4427694392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#discussion_r4428399876
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep/semgrep-core.nix b/pkgs/development/python-modules/semgrep/semgrep-core.nix

I gave it another go, and figured out what the actual problem was, as i had not a lot of knowledge about how patchelf works, I am not sure if what i made now is "equivalent" to what there was, but it seems to work fine, i had to "move" the `${stdenv.cc.libc}/lib` into the `$out/bin/libs/` so that the rpath will not take as much room.

Let me know what you think.
