From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbt: wrong jre version + can't override jdk path
Date: Sun, 20 Jul 2025 19:56:06 +0000
Message-ID: <426133.c3094736310@nixpkgs.nixlore.dev>
In-Reply-To: <426133@nixpkgs.nixlore.dev>
References: <426133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426133#issuecomment-3094736310
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This application seems to prefer building (and probably using) Java 8. See https://github.com/sbt/sbt/blob/f284e809d41f27ceefadc58534c07bf41405a25d/build.sbt#L25.

I think we should prefer changing the current derivation to use `jre8`. Paging maintainers @NeQuissimus and @kashw2 for opinions.

@sbancuz Another fix you can do is `sbt.override { jre = pkgs.jre8; }`, or whichever other preferred JRE you want. This should be a more permanent fix for your configuration.
