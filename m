From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsdiff: init at 1.85
Date: Tue, 22 Jul 2025 15:35:06 +0000
Message-ID: <427461.c3103427983@nixpkgs.nixlore.dev>
In-Reply-To: <427461@nixpkgs.nixlore.dev>
References: <427461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427461#issuecomment-3103427983
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current consensus is to use `pkgs/by-name`, unless it's a library of some sort. Does Nsdiff have any value as a library? Glancing at the source, it seems to only have three scripts

@acid-bong I tried to move it there. I was really unsure how this can be properly combined with the perl setup to offer it under different perl interpreter versions (perl538Packages.nsdiff and perl540Packages.nsdiff). The `buildPerlPackage` function is seemingly not in scope in `all-packages.nix` (and therefore also in pkgs/by-name?), and only in `perl-packages.nix`. I could use/provide a version from a fixed perl version, i.e. `pkgs.perl540Packages.buildPerlPackage` if that's preferred.

And while I only use it as an executable, nsdiff seems to provide a perl package potentially usable as a library, at least `lib/perl5/site_perl/5.40.0/DNS/nsdiff.pm` is in the output.
