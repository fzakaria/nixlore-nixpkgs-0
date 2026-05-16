From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Sat, 16 May 2026 12:09:36 +0000
Message-ID: <513844.c4466805301@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#issuecomment-4466805301
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change appears to introduce a regression for `pkgs.pkgsLLVM`.

Before this PR, `lib.systems.equals pkgs.stdenv.hostPlatform pkgs.pkgsLLVM.stdenv.hostPlatform` evaluated to `false`. After this PR was merged, it now evaluates to `true`.

That directly causes `pkgs.pkgsLLVM.hello == pkgs.hello` :(
