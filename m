From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot: grammar maintainers can't merge tree-sitter grammar updates
Date: Fri, 08 May 2026 15:35:20 +0000
Message-ID: <516770.c4407681582@nixpkgs.nixlore.dev>
In-Reply-To: <516770@nixpkgs.nixlore.dev>
References: <516770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516770#issuecomment-4407681582
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First: this is intentional; we can't really know in general how attributes map to files outside of a by-name directory, and we need that in order to determine which maintainers to use.

I'd add another option to your list: we can implement NixOS/nixpkgs-vet#31. I have actually already started this, and @quantenzitrone has given it a try as well. But it will be much easier to implement in early July (when we won't be supporting 25.11 anymore), as we can then take advantage of #483820 to simplify the nixpkgs-vet codebase greatly (I have a draft of this in NixOS/nixpkgs-vet#189). Then the tree-sitter grammars can be split into their own files/directories.
