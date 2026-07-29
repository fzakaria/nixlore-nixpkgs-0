From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.jcef: keeps reference to openjdk25 in RPATH, increasing closure size by 650 MiB
Date: Wed, 29 Jul 2026 22:25:06 +0000
Message-ID: <547183.c5123990176@nixpkgs.nixlore.dev>
In-Reply-To: <547183@nixpkgs.nixlore.dev>
References: <547183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547183#issuecomment-5123990176
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JBR pulls JDK because JCEF is currently linked against it. 

https://github.com/NixOS/nixpkgs/blob/52901aaaa4c43a3efaebd76dc3c9dc109149cf18/pkgs/development/compilers/jetbrains-jdk/jcef.nix#L104

One thing we can do is to strip this out after build. 

Yes, `homePath` seems broken for no-jcef builds. I may have some cycles to fix it this weekend.
