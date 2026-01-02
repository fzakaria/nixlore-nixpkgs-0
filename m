From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: make xrandr a propagated build input
Date: Fri, 02 Jan 2026 16:32:57 +0000
Message-ID: <476233.c3705734932@nixpkgs.nixlore.dev>
In-Reply-To: <476233@nixpkgs.nixlore.dev>
References: <476233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476233#issuecomment-3705734932
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't really understood when should we use `propagatedBuildInputs` over `buildInputs`, from [stdenv dependency propagation docs](https://github.com/NixOS/nixpkgs/blob/c0b0e0fddf73fd517c3471e546c0df87a42d53f4/doc/stdenv/stdenv.chapter.md#dependency-propagation-ssec-stdenv-dependencies-propagated), I see it's usually used for interpreted languages like Python and important for cross compilation. But why don't we need to put eg. `gtk3` into `propagatedBuildInputs` or why is `buildInputs` enough for compiled packages?

For e.g. 'gtk3', the build process puts a link to the full path of gtk3 into the binary.

For 'xrandr', apparently arandr looks for xrandr on the PATH. Adding it to 'propagatedBuildInputs' puts it on that PATH.

Another solution would be to patch arandr so that it uses the full path of the xrandr `buildInput`. The advantage of that approach is that we don't need to put it into `propagatedBuildInputs` and we don't "pollute" users' systems that only depend on arandr with xrandr. On the other hand it'd be slightly more complicated and deviate from upstream. Either would be OK imho.
