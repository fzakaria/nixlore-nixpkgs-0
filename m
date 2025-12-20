From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: switch broken unmaintained razor grammar to newer version
Date: Sat, 20 Dec 2025 15:09:52 +0000
Message-ID: <472724.c3677888361@nixpkgs.nixlore.dev>
In-Reply-To: <472724@nixpkgs.nixlore.dev>
References: <472724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472724#issuecomment-3677888361
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `nix-build -A tree-sitter-grammars.tree-sitter-razor` is happy, and even hits the nix cache for the result, `nixpkgs-review` fails for me when it rebuilds `diffsitter`:
```
python-tree-sitter-razor> configuration error: `project.version` must be pep440
python-tree-sitter-razor> DESCRIPTION:
python-tree-sitter-razor>     The version of the project as supported by :pep:`440`.
python-tree-sitter-razor>
python-tree-sitter-razor> GIVEN VALUE:
python-tree-sitter-razor>     "0.0.0+rev=fe46ce5"
python-tree-sitter-razor>
python-tree-sitter-razor> OFFENDING RULE: 'format'
```
So I'll see if there's a PEP 440 way to express the same version and try again.
