From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: sagittarius-scheme
Date: Thu, 20 Nov 2025 07:03:49 +0000
Message-ID: <449328.c3556248705@nixpkgs.nixlore.dev>
In-Reply-To: <449328@nixpkgs.nixlore.dev>
References: <449328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449328#issuecomment-3556248705
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two sources of non-determinism:

The Scheme compiler uses a global gensym_count counter that generates symbols like sg__rc_cgen9375. During parallel build, the counter is updated in different orders so it's not reproducible.

The documentation generator creates footnote anchors with random UUIDs.
