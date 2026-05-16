From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-knots: 29.3.knots20260210 -> 29.3.knots20260508
Date: Sat, 16 May 2026 22:45:45 +0000
Message-ID: <519753.c4468445809@nixpkgs.nixlore.dev>
In-Reply-To: <519753@nixpkgs.nixlore.dev>
References: <519753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519753#issuecomment-4468445809
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something wrong with the SHA256SUMS.asc hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/3gqhj29kyx02s1ydyvkyzw791axkr74n-SHA256SUMS.asc.drv':
         specified: sha256-LG3PC3eXTKnHxCLSfd9jHpd5gZkB4/wQkA0o5HB4ktg=
            got:    sha256-UKjOoJdNWo0P0rtxzYlFoCvKP13LXW5bOagC4DfG0jo=
```
After accounting for that, the build fails due to a missing public key:
```
gpg: Signature made Fri May 15 20:43:28 2026 UTC
gpg:                using RSA key 714D731C6FA78DD1EB39C61667058F335E9FDCE4
gpg:                issuer "greg.t**********@********"
gpg: Can't check signature: No public key
```
I don't see an imported key that looks like it belongs to Greg:

https://github.com/user-attachments/assets/edf9c30c-69a0-4bc7-860a-75b33d87acb3

The list above seems to match the keys listed at https://github.com/bitcoinknots/guix.sigs/tree/6ef44651f6292c7d977e270defff181e8b8abe0b/builder-keys , so I'm not sure where that key is coming from.
