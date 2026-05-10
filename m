From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymupdf: 1.27.2.2 -> 1.27.2.3
Date: Sun, 10 May 2026 02:07:36 +0000
Message-ID: <514261.rc3214183994@nixpkgs.nixlore.dev>
In-Reply-To: <514261.rc3211047204@nixpkgs.nixlore.dev>
References: <514261@nixpkgs.nixlore.dev> <514261.rc3211047204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514261#discussion_r3214183994
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix

I found the root cause after bisecting and then tested across platforms. This is Darwin-only and is a known bug in SWIG, see https://github.com/swig/swig/issues/3279

I put the test exclusions back into Darwin-only.
