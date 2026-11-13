From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.llm: 0.35 -> 0.37.1, plugin updates, and 15 new plugins
Date: Fri, 13 Nov 2026 19:05:17 +0000
Message-ID: <586490.rc4567452126@nixpkgs.nixlore.dev>
In-Reply-To: <586490.rc4532318725@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev> <586490.rc4532318725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490#discussion_r4567452126
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch b/pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch
> @@ -0,0 +1,14 @@
> [...]
> +@@ -1,4 +1,11 @@
> ++import os
> ++
> + import llm
> ++
> ++# Importing pymupdf4llm prints a recommendation to install pymupdf_layout on
> ++# stdout, which corrupts the output of every `llm` command.
> ++os.environ.setdefault("PYMUPDF_SUGGEST_LAYOUT_ANALYZER", "0")

Let's find out about this later.
