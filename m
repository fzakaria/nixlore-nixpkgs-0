From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Fri, 06 Nov 2026 14:48:16 +0000
Message-ID: <583240.c6687618809@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#issuecomment-6687618809
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a trade-off between 1. ease of use (in any given development, there should be at most one copy of a library, so non-default configuration options make life harder to the users, see for instance your recent experience with using `mdx`), and 2. bloat size of the unused dependencies (a library with a lot of enabled optional dependencies may have a large closure size and every user pays the corresponding cost).

The common practice is to have a sane default and to use the default. The case of `mdx` is rather specific: users usually just use `mdx.bin` which does not depend (at run-time) on its build-time dependency so is it fine to use both `mdx.bin` and `logs` even if `mdx` is built with a different version of `logs`.
