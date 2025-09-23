From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Tue, 23 Sep 2025 02:26:13 +0000
Message-ID: <444844.c3322142634@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3322142634
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sparrow is built with temurin 22, which isn't an LTS release. So, if JFX 23 and 24 get dropped that we'd be using JDK 25 with JFX 21. I have concerns about that.

Sparrow 2.2.3 requires JDK 22+ and uses JavaFX 23. It seems to work with JavaFX 24 (from our testing on the other PR) and is known to be incompatible with JavaFX 25. In general, Java FX xx should work with newer JDKs.

I think we should be fine using JDK 25 with JavaFX 23 or 24. So I propose we try for three phases:

1. Upgrade to JDK 24 / JavaFX 24 (both from zulu24) via PR #445018. This will allow Nixpkgs to drop JDK 23 and JFX 23.
2. Migrate to JDK 25 / JavaFX 24 (zulu25 w/o FX and where JavaFX 24 is a separate, direct dependency) and we merge modules from three main sources: (JDK, Sparrow, Nix JavaFX build)
3. Migrate to JDK 25 / JavaFX 25 as soon as upstream Sparrow supports it (or we figure out how to patch or build from source, whichever happens sooner.)

Of course, I'd like to see it built from source eventually, but these steps seem reasonable for the short run.

And, to be clear, my knowledge is limited and I don't know that this will work, but I think/hope it will. Unless someone knows a reason why it won't work, I think we should try.

> 
> An approach which may work is to use the Temurin JDK which comes bundled with sparrow. Currently the sparrow package removes the bundled JDK, but since Nixpkgs has a package for Temurin, it suggests that it may be possible to get the bundled JDK to work.

Don't the native libraries for JavaFX need to be processed with patchElf?
