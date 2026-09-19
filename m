From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Sane defaults in ccacheWrapper
Date: Sat, 19 Sep 2026 13:40:41 +0000
Message-ID: <564928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564928
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand,

The nature of the Nix sandbox makes `ccache` unusable without overriding some variables. Namely,

- `CCACHE_DIR` defaults to `/homeless-shelter/.cache/ccache` which is not writeable
- `CCACHE_UMASK` doesn't allow sharing the cache between multiple users whilst Nix builds are made by various users (`nixbld`N)

There is no point in keeping these defaults that can never work, I suggest that ccacheWrapper by default sets `CCACHE_DIR` to a writeable directory, say `/ccache`, and `CCACHE_UMASK` to `007` as suggested in the [Nix Wiki CCache page](https://nixos.wiki/wiki/CCache).

Then you could just override your derivations to use `ccacheStdenv`, add the extra-sandbox-path `/ccache=$YOUR_CCACHE_DIRECTORY`, fix the permissions of `$YOUR_CCACHE_DIRECTORY` and it would just work, no need for overriding.

As a bonus, why not check the permissions of `CCACHE_DIR` at eval-time (the environment variables should probably be made an attrset anyway to allow merging ccacheWrapper's default with the extra option the user sets) and display a nice error message with instructions on how to set-up a directory with the right permissions.

**Side-note:** The Wiki also suggests setting `CCACHE_COMPRESS` and `CCACHE_SLOPPINESS` though I don't understand these so I don't know why. But if they also allow better integration with the sandbox maybe they should be set by default as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564928
