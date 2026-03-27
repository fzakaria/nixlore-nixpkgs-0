From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 22:17:12 +0000
Message-ID: <503858.c4145656396@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4145656396
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie so I managed to get something working. It's pretty much a WIP commit but I would like you to validate this implementation makes sense already.

So now the `genSecretsReplacement` needs two additional arguments, the `generator` which is a nix function that is used to generate the config file and the `escape_style` which is the best I found to be able to sanitize secrets on the target host when they replace placeholders in the config file.

The best would've been to be able to serialize the generator but that does not exist. The closest I found was to do:

```bash
fn=lib.toJSON nix eval --impure --expr 'let nixpkgs = import ./. {}; fs = nixpkgs.lib.splitString "." (builtins.getEnv "fn"); f = nixpkgs.lib.foldl (base: name: builtins.getAttr name base) nixpkgs fs; in f "abcd"'
"\"abcd\""
```

But that is frown upon, rightfully so.

So I resorted to have the `replace-secrets.py` itself understand how to sanitize the secret. Another option would be to have `genSecretsReplacement` accept some python code that is evaluated inside `replace-secrets` but I don't really like that.
