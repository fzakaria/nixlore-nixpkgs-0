From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Wed, 08 Oct 2025 21:02:08 +0000
Message-ID: <450065.c3383226830@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#issuecomment-3383226830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to either port each package referencing `webkitgtk_4_0` to `webkitgtk_4_1` or drop it.

If the package does not have any other transitive dependency on `libsoup_2_4` porting should be trivial – it is API compatible so you can just replace pkg-config name in the build system and in `gi.require_version` ([example](https://github.com/pytrainer/pytrainer/pull/281)).

Symbols from `libsoup_2_4` and `libsoup_3` (that would be brought by `webkitgtk_4_1`) conflict so if the webview feature cannot be disabled, dropping the package will be the only option.
