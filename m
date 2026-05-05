From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler{Env,App}: use checksums in `Gemfile.lock` instead of relying on `gemset.nix`
Date: Tue, 05 May 2026 17:29:13 +0000
Message-ID: <516952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516952
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 2.6 (released in 2024), Bundler supports generating sha256 checksums in `Gemfile.lock`. The hash is in base16 format, and it is the same as the hash that bundix would have generated. Users can enable the checksums functionality by the `--add-checksums` command line flag. This behavior is now the default since version 4. This means that a lot of Ruby projects will now have sha256 checksums for their dependencies in their `Gemfile.lock` files. This renders `gemset.nix` redundant as it does not contain more information than `Gemfile.lock` anymore. Using checksums directly from Gemfile.lock also makes Nixpkgs independent of bundix, which has not been developed for 3 years now. It also reduces excessive lockfiles in Nixpkgs (related: #327063).

CC @manveru @zimbatm @nyarly @cstrahan @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516952
