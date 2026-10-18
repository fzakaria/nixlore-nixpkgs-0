From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Sun, 18 Oct 2026 12:17:05 +0000
Message-ID: <573565.c6249811840@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-6249811840
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my particular case, I am trying to build a dynamically linked piece of software in a Nix development Shell but run it on a Debian-based machine. Mostly this is working, provided I pay attention to the version of software that I use in my devShell; then remain issues such as this one, where `sqlite` writes no SONAME, so the linker picks up on `libsqlite3.so` without version, and that isn't available on Debian without installing the dev packages for `sqlite3`.

I do realise that this is a pretty unusual workflow and that nixpkgs shouldn't cater to it; and I can definitely just use an overlay anyway (modulo rebuilding a significant chunk of nixpkgs, but OK), but it also felt a little cleaner to me to compile and package with the proper SONAME and everything, hence the PR. I don't think it will improve the compilation of any package in nixpkgs, nor should it break anything, so feel free to disregard the PR entirely!
