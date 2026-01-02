From: "BrianBlowtasky" <BrianBlowtasky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netcat-openbsd
Date: Fri, 02 Jan 2026 10:01:59 +0000
Message-ID: <475983.c3704953665@nixpkgs.nixlore.dev>
In-Reply-To: <475983@nixpkgs.nixlore.dev>
References: <475983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475983#issuecomment-3704953665
X-GitHub-Login: BrianBlowtasky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  This is a GCC-15 C23 compatibility issue. The quit() function is declared as void quit() which in C23 means void quit(void), but signal() expects void (*)(int).

  Debian fixed this in https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg2032045.html with two line changes:

  netcat.c line 241 (declaration):

  -static void quit();
  +static void quit(int sig);

  netcat.c line 2238 (definition):

  -static void quit()
  +static void quit(__attribute__((unused)) int sig)

  This fix is included in netcat-openbsd 1.229-1. Nixpkgs is currently on 1.219-1.

  Options:
  1. Update to 1.229+ from Debian
  2. Apply the two-line patch to the current version
