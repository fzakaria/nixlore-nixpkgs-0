From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Sun, 23 Aug 2026 21:05:56 +0000
Message-ID: <534637.c5388460200@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#issuecomment-5388460200
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DazWorrall Hello & thanks for your effort in cleaning this up as well as your patience!
I finally got around to give this a proper review and a bit of testing: 

* we'd need a default IMO. This seems to fail eval if the option is not set.
* for GCE, the image-specific option seems to silently "win" over the new option if both are set
* there's a few other builder with custom config file options which are easy enough to add.
* new options should be mentioned in the release notes
* the whole PR is one logical change so far IMO and should therefore be squashed.

Most of it looked easy enough to fix, so I pushed a few commits fixing those to
https://github.com/NixOS/nixpkgs/compare/master...phaer:nixpkgs:pr-534637

Even though maintainer changes are allowed for your branch, I wanted to leave you to decide which parts to incorporate here. WDYT?
