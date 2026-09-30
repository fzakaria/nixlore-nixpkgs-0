From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tts: broken due to breaking change in transformers dependency
Date: Wed, 30 Sep 2026 02:23:32 +0000
Message-ID: <480827.c5902823460@nixpkgs.nixlore.dev>
In-Reply-To: <480827@nixpkgs.nixlore.dev>
References: <480827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480827#issuecomment-5902823460
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent hours troubleshooting and trying to get the package to work, to no avail.
At first I thought it just needed to get bumped. And it almost did? But for some reason #449483 got closed as "Already done.", did he rather mean the package is "done for"?
But no, It's even more broken now since tts depends on tensorflow and [tensorflow has no python 3.14 support yet](https://github.com/NixOS/nixpkgs/blob/8325bda475e709b157aa7a5c63cebb9a4e4fce04/pkgs/development/python-modules/tensorflow/default.nix#L597) [and it doesn't seem to be moving much](https://github.com/tensorflow/tensorflow/issues/102890). Even though tensorflow nightly [does have a 3.14 build now](https://github.com/tensorflow/tensorflow/issues/117172#issuecomment-4412731125). But I can't be arsed.
So I didn't even get to try and fix the python uv build issue (which seemed more approachable than the current breakage).

I was so excited when I saw I could basically just have `services.tts.server.name.enable = true` and have a tts server.
NixOS options that depend on broken packages should get a big red flag saying NUH UH on them in NixOS search. Ugh.
