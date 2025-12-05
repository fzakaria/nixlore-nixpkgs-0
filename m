From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: build with openssh
Date: Fri, 05 Dec 2025 15:31:48 +0000
Message-ID: <467408.c3617394149@nixpkgs.nixlore.dev>
In-Reply-To: <467408@nixpkgs.nixlore.dev>
References: <467408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467408#issuecomment-3617394149
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff debian applies to the latest version of their cvs package: http://deb.debian.org/debian/pool/main/c/cvs/cvs_1.12.13+real-30.diff.gz

You can see that they add `--with-rsh=/usr/bin/ssh`, and Ubuntu does the same but I had a harder time accessing ubuntu package sources than debian's.

I checked what Arch does with their cvs package, and they actually don't add this configure flag. Then I checked Fedora, and they do set the default to ssh. So basically the distros I've used before configure with ssh, but some modern and popular distros do not.

Maybe it should be left as is, then. At runtime cvs will use whatever is specified in the `CVS_RSH` environment variable if it's present. I just expected it to work like it had before for me out of the box, but maybe some people actually do still use it with rsh and this change would screw them up. I've just never done so.
