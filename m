From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Many) Haskell packages relying on c2hs for bindings break with gcc15/C23 default
Date: Fri, 09 Jan 2026 11:01:32 +0000
Message-ID: <478368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478368
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc15 (because it defaults to C23 now) expands headers a little different now. For example `bool` remains in the output since how booleans are defined changed in C23. Unfortunately, `language-c`/`c2hs` don't seem to able to parse such headers. There seem to also be other issues, this is just the only one I've "diagnosed" so far.

Below are current failures (on haskell-updates) that are caused by a parse error in c2hs:
 
- [avif](https://hydra.nixos.org/build/318371946/nixlog/1)
- [hdf5-lite](https://hydra.nixos.org/build/318374103/nixlog/1)
- [heystone](https://hydra.nixos.org/build/318374182/nixlog/1)
- [nfc](https://hydra.nixos.org/build/318375532/nixlog/1)
- [regex-rure](https://hydra.nixos.org/build/318376389)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478368
