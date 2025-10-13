From: "anarion80" <anarion80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Mon, 13 Oct 2025 16:56:45 +0000
Message-ID: <448456.c3398302489@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3398302489
X-GitHub-Login: anarion80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, `strace -f` was indeed enlightening in my case! Just before coredump I could see lots of:

```log
[pid 388238] stat("/home/anarion/.config/qt5ct/qt5ct.conf", {st_mode=S_IFREG|0444, st_size=869, ...}) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] stat("/home/anarion/.config/qt5ct/qt5ct.conf", {st_mode=S_IFREG|0444, st_size=869, ...}) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] stat("/home/anarion/.config/qt5ct/qt5ct.conf", {st_mode=S_IFREG|0444, st_size=869, ...}) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
[pid 388238] newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2654, ...}, 0) = 0
```
which immediately clicked with the fact that I have those qt5ct files created on NixOS using home manager, so read only.

When I disabled creating them, Davinci finally started! Perhaps it expects to write to them or at least to have some different permissions.
