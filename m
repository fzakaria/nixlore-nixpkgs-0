From: "DavidArsene" <DavidArsene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.jcef: keeps reference to openjdk25 in RPATH, increasing closure size by 650 MiB
Date: Wed, 29 Jul 2026 20:02:35 +0000
Message-ID: <547183.c5122868991@nixpkgs.nixlore.dev>
In-Reply-To: <547183@nixpkgs.nixlore.dev>
References: <547183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547183#issuecomment-5122868991
X-GitHub-Login: DavidArsene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, maybe a separate bug, but `homePath` is [unconditionally set to `${jetbrains.jdk}/lib/openjdk`](https://github.com/NixOS/nixpkgs/blob/52901aaaa4c43a3efaebd76dc3c9dc109149cf18/pkgs/development/compilers/jetbrains-jdk/default.nix#L43), ignoring `withJcef`. Thus, `jetbrains.jdk-no-jcef.home` still refers to `jetbrains.jdk` (with JCEF)
