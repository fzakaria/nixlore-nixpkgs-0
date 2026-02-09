From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 09 Feb 2026 15:06:25 +0000
Message-ID: <452275.c3872279200@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3872279200
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible/does it make sense to run helix without any grammars ? in which case, they could be moved to another output if someone doesn't want to download everything.

Well, I can tell you that it starts and doesn't give any error, syntax highlighting simply doesn't work. I guess that also navigating/editing the code through the AST will not work but I haven't tried. I don't know if `hx --health` will correctly tell you what features are not supported for each language.

> provide a wrapped helix that allows users to configure or override which grammars are included.

Overriding grammars is already supported by this PR. But you can't remove them (perhaps you could override them with derivations producing an empty output, I don't know if it would work and however it's an hack).

> Can be done later as suggested. My understanding is that derivation closure size remain similar before/after this PR ?

Exactly, this is why I proposed to do it separately. It's a **potential** improvement independent from this PR.

[Here](https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3408199082) my comment with the sizes before and after this PR (very similar).
