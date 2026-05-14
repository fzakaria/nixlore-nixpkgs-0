From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Fix biggest/smallest supported int comment
Date: Thu, 14 May 2026 10:10:59 +0000
Message-ID: <519853.r4289113597@nixpkgs.nixlore.dev>
In-Reply-To: <519853@nixpkgs.nixlore.dev>
References: <519853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519853#pullrequestreview-4289113597
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Verfied in the nix repl (Nix 2.34.5)

```nix-repl
# Positive boundary
nix-repl> 9223372036854775807
9223372036854775807

nix-repl> 9223372036854775808
error: invalid integer '9223372036854775808'
       at «string»:1:1:
            1| 9223372036854775808


# Negative boundary (more tricky, because the parser seems to interpret -9223372036854775808  as a string. )

nix-repl> -9223372036854775807 -1  
-9223372036854775808

nix-repl> -9223372036854775807 -2
error:
       … while calling the 'sub' builtin
         at «string»:1:22:
            1| -9223372036854775807 -2
             |                      ^

       error: integer overflow in subtracting -9223372036854775807 - 2
       
# Parser acting weird

nix-repl> -9223372036854775808
error: invalid integer '9223372036854775808'
       at «string»:1:2:
            1| -9223372036854775808
             |  ^

nix-repl> -9223372036854775807
-9223372036854775807

```
