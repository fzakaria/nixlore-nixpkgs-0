From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib:*recursive*: Mapping and filtering functions dont give enough control
Date: Wed, 01 Oct 2025 13:10:18 +0000
Message-ID: <447489.c3356225991@nixpkgs.nixlore.dev>
In-Reply-To: <447489@nixpkgs.nixlore.dev>
References: <447489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447489#issuecomment-3356225991
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using two separate functions enforces structure, but it might limit flexibility and require redundancy in code and operations, if the recursion and collection decisions are based on the same data.

For the unified variant I would personally prefer using opcode enums over strings, despite being more verbose. While it makes no difference with respect to Nix’ type system – in a statically typed language an enumeration type would limit the returnable values –, encoding the behaviour in a string just feels wrong to me. But that is a very subjective aspect.

It’s a pity that complex data structures always require allocation. Otherwise an attribute set or list of booleans might be adequate.
