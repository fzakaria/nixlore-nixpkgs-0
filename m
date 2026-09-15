From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add detachArg to toCommandLineGNU
Date: Tue, 15 Sep 2026 18:00:25 +0000
Message-ID: <495240.c5685377457@nixpkgs.nixlore.dev>
In-Reply-To: <495240@nixpkgs.nixlore.dev>
References: <495240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495240#issuecomment-5685377457
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not exactly contrary to the point of this format. The concept of optional option arguments originated as a [GNU getopt extension within glibc](https://sourceware.org/glibc/manual/2.44/html_node/Using-Getopt.html):

> The *options* argument is a string that specifies the option characters that are valid for this program. An option character in this string can be followed by a colon (‘`:`’) to indicate that it takes a required argument. If an option character is followed by two colons (‘`::`’), its argument is optional; this is a GNU extension.

The reason I avoided space separators entirely when I initially wrote `toCommandLineGNU` is because they can cause some nasty problems (which is why I mention in the documentation for `detachArg` that "The use of this option is generally discouraged"):

* Long options: If `--option` requires an argument, `--option value` will work fine, but if the argument is optional, `value` will be interpreted as a positional argument rather than as an argument to `--option`. The `--option=value` syntax avoids this issue entirely, there is no ambiguity.
* Short options: Basically the same issue applies, with one extra problem: The `-ovalue` syntax cannot represent empty strings in a way that doesn't break when the argument is required. For example, just emitting `-o` to mean "the value of `-o` is an empty string" will break if the option requires an argument because whatever follows will be interpreted as an option argument. On the flip side, emitting `-o ''` will break if the option argument is optional, because the empty string will be interpreted as a positional argument instead.

What I'm getting at is that you can't reliably generate these options without knowing in advance some of the subtleties of what the option parser expects. In practice it's not *that* much of an issue because I expect most people to just use the long options in Nix code anyway (which avoid these issues entirely), but that doesn't mean that short options and their edge cases shouldn't be supported by `toCommandLineGNU`.

> The usage in the `nix.gc` PR certainly looks like it'd benefit from that.

The fact that this also makes programs which have an unconventional parser like `nix-collect-garbage` work is basically just incidental, and yes in those cases it's not very difficult to just use `toCommandLine` instead, that's what it was made for.

(Sorry if this reply is a bit long-winded)
