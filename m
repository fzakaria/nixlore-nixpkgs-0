From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.11.0 -> 3.11.1
Date: Fri, 03 Apr 2026 10:26:48 +0000
Message-ID: <505517.c4182908899@nixpkgs.nixlore.dev>
In-Reply-To: <505517@nixpkgs.nixlore.dev>
References: <505517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505517#issuecomment-4182908899
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build QOwnNotes with `nix build --no-link github:r-ryantm/nixpkgs/0d99e2b48bfa3248c1b2c0be9146fc58317f4b41#qownnotes` and it built fine... 🤔

Apart from some of those in the end after the build was finished:

```
Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig
```

I only got some deprecation warnings:

- `Botan::PBKDF::create(...)` is deprecated in Botan 3
- `Botan::Cipher_Dir::ENCRYPTION` / `DECRYPTION` are deprecated in Botan 3

I updated QOwnNotes to use the newer Botan 3 password-hash API and the non-deprecated cipher direction enums, while keeping compatibility with the bundled Botan 2 fallback in https://github.com/pbek/QOwnNotes/commit/134e618ad1db583fa3408dc5ad7e0baec75706a4. I will put that into the next release.

So from what I can tell, this PR is not currently broken by Botan 3.11.1 itself. ️🤷🏻
