From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeBSD 15.1 port: gnulib `posix_spawn_file_actions_addchdir` conflict and bootstrap libc++ incompatibility
Date: Sun, 23 Aug 2026 20:13:30 +0000
Message-ID: <547080.c5388225868@nixpkgs.nixlore.dev>
In-Reply-To: <547080@nixpkgs.nixlore.dev>
References: <547080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547080#issuecomment-5388225868
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you're using the version of nix from before sandboxing support for freebsd landed. These issues are all expected if you are building without a sandbox, and we can only provide support for building with a sandbox. Please try upgrading to nix 2.35, make sure the sandbox config options are set (which probably will include setting up a posix-compatible shell for inclusion in the sandbox), and try again.
