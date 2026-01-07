From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.5 -> 6.6
Date: Wed, 07 Jan 2026 06:38:40 +0000
Message-ID: <477454.c3717535719@nixpkgs.nixlore.dev>
In-Reply-To: <477454@nixpkgs.nixlore.dev>
References: <477454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477454#issuecomment-3717535719
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bacula` fails to build after the update in `staging` as:

```
$ nix build --no-link -f. -L bacula
...
bacula> Compiling conio.c
bacula> conio.c:150:23: error: aggregate 'termios old_term_params' has incomplete type and cannot be defined
bacula>   150 | static struct termios old_term_params;
bacula>       |                       ^~~~~~~~~~~~~~~
bacula> conio.c: In function 'void rawmode(FILE*)':
bacula> conio.c:939:19: error: aggregate 'termios t' has incomplete type and cannot be defined
bacula>   939 |    struct termios t;
bacula>       |                   ^
bacula> conio.c:948:8: error: 'tcgetattr' was not declared in this scope; did you mean 'tigetstr'?
bacula>   948 |    if (tcgetattr(0, &old_term_params) != 0) {
bacula>       |        ^~~~~~~~~
bacula>       |        tigetstr
bacula> conio.c:954:11: error: 'VMIN' was not declared in this scope; did you mean 'CMIN'?
bacula>   954 |    t.c_cc[VMIN] = 1; /* satisfy read after 1 char */
bacula>       |           ^~~~
bacula>       |           CMIN
...
```
