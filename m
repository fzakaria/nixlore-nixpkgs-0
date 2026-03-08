From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stub-ld: shrink build closure and re-enable i686 version on x86_64
Date: Sun, 08 Mar 2026 01:49:36 +0000
Message-ID: <497575.c4017942856@nixpkgs.nixlore.dev>
In-Reply-To: <497575@nixpkgs.nixlore.dev>
References: <497575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497575#issuecomment-4017942856
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerns I have with the current implementation:
- The way I'm getting the relevant strings for cross-compilation is pretty ugly.
- Since M2 lacks a preprocessor and all input files must be explicitly listed, future updates to stage0-posix that change the file structure of m2libc could break this build script.

The cleanest solution to both problems would probably be to add a simple builder that abstracts these concerns away to stage0-posix itself. Not sure how the maintainers would feel about that, though.
