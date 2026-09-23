From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: init at 1.0.0
Date: Wed, 23 Sep 2026 19:36:27 +0000
Message-ID: <561411.c5801597130@nixpkgs.nixlore.dev>
In-Reply-To: <561411@nixpkgs.nixlore.dev>
References: <561411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561411#issuecomment-5801597130
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a `shims` output that contains `cc`, `c++`, `gcc`, `g++`, `clang`, and `clang++` shims. The intention is that it can be used as
```nix
environment.systemVariables.PATH = lib.mkBefore ["${pkgs.kache.shims}/bin"];
```
though I haven't tested this.

@musjj thanks for the pointer on `NIX_LDFLAGS`. I've added `-lc` on the platform in question
