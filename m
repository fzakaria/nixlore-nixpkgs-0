From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Sat, 16 Aug 2025 01:38:42 +0000
Message-ID: <433710.c3193129124@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3193129124
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, it seems like Snix and Tvix already reject this test due to using a more compliant TOML parser:

```
note: while evaluating this Nix code
 --> /snixbolt:1:1
  |
1 | (builtins.fromTOML "v=0x${builtins.hashString "sha256" "test"}").v
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: while evaluating this as native code (force)
 --> /snixbolt:1:2
  |
1 | (builtins.fromTOML "v=0x${builtins.hashString "sha256" "test"}").v
  |  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
error[E035]: Error converting TOML to a Nix value: error in TOML serialization: TOML parse error at line 1, column 3
  |
1 | v=0x9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08
  |   ^
number too large to fit in target type

 --> /snixbolt:1:2
  |
1 | (builtins.fromTOML "v=0x${builtins.hashString "sha256" "test"}").v
  |  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

and funnily enough, so did 2.3:

```
nix-repl> (builtins.fromTOML "v=0x${builtins.hashString "sha256" "test"}").v
error: while parsing a TOML string at (string):1:2: Malformed number (out of range: stoll: out of range) at line 1
```
