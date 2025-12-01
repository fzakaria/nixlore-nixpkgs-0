From: "sdresen" <sdresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpad: unable to build bc undefined macro: AM_GNU_GETTEXT_VERSION
Date: Mon, 01 Dec 2025 01:56:29 +0000
Message-ID: <444692.c3594204474@nixpkgs.nixlore.dev>
In-Reply-To: <444692@nixpkgs.nixlore.dev>
References: <444692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444692#issuecomment-3594204474
X-GitHub-Login: sdresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was struggling with a very similar issue when trying to build 25.11.  Not sure if this entirely the same but sharing the solution I used to solve this problem.  Credit to Anthropic's Claude for the solution.  I went round and round pumping the error logs into Claude to finally arrive at a fix that seems to work.

I added the code in the attachment to the top of the Modules section of my flake.nix:

[2511-xpad-temp-fix.txt](https://github.com/user-attachments/files/23843747/2511-xpad-temp-fix.txt)

Just to summarize what the fix was:

- Added `gettext` to `nativeBuildInputs`
- Changed `AM_GNU_GETTEXT_VERSION` to `AM_GNU_GETTEXT_REQUIRE_VERSION` in configure.ac to allow newer gettext versions
- Set the `ACLOCAL` environment variable to point to the correct location of gettext's m4 macros at `/share/gettext/m4` (not /share/aclocal)
