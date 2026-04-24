From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord packages now depend on insecure OpenSSL 1.1
Date: Fri, 24 Apr 2026 17:14:25 +0000
Message-ID: <513122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513122
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to https://github.com/NixOS/nixpkgs/pull/507728, around how we should handle Discord's new OpenSSL 1.1 dependency

That PR updated the Linux Discord packages for Discord's new distro layout. The awkward leftover is that Discord now ships native modules linked against OpenSSL 1.1.

For a reproducible example, using nixpkgs commit `9fbfe38ef3db396b357c3438c016d0dbc8cb7129`:
```bash
# See insecure warning for ptb package
nix --extra-experimental-features 'nix-command flakes' run github:NixOS/nixpkgs/9fbfe38ef3db396b357c3438c016d0dbc8cb7129#legacyPackages.x86_64-linux.discord-ptb --impure

# See OpenSSL 1.1
nix --extra-experimental-features 'nix-command flakes' shell \
  github:NixOS/nixpkgs/9fbfe38ef3db396b357c3438c016d0dbc8cb7129#brotli \
  github:NixOS/nixpkgs/9fbfe38ef3db396b357c3438c016d0dbc8cb7129#binutils \
  --command bash -euo pipefail -c '
    src=$(nix --extra-experimental-features "nix-command flakes" build \
      --no-link --print-out-paths --expr '\''
        let
          pkgs = (builtins.getFlake "github:NixOS/nixpkgs/9fbfe38ef3db396b357c3438c016d0dbc8cb7129").legacyPackages.x86_64-linux;
          source = pkgs.discord-ptb.source.modules.discord_dispatch;
        in
          pkgs.fetchurl { inherit (source) url hash; }
      '\'')

    tmp=$(mktemp -d)
    trap "rm -rf $tmp" EXIT

    brotli -d < "$src" | tar -xf - -C "$tmp"

    readelf -d "$tmp/files/discord_dispatch.node" | grep NEEDED
    readelf -W --dyn-syms "$tmp/files/discord_dispatch.node" \
      | awk '\''$7 == "UND" && /OPENSSL/ { print $8 }'\'' \
      | head
  '
```
Relevant output:
```console
Shared library: [libssl.so.1.1]
Shared library: [libcrypto.so.1.1]
ENGINE_init@OPENSSL_1_1_0
X509_STORE_set_flags@OPENSSL_1_1_0
SSL_CTX_free@OPENSSL_1_1_0
```
So the current behavior is _technically correct_: affected Discord variants depend on `openssl_1_1`, and users must allow `openssl-1.1.1w` through `permittedInsecurePackages`.

The question is whether the current behavior gives Discord users the "right message"

Discord is popular, and most users will compare this with other ways of installing Discord. Flatpak and other distros generally do not block Discord over this, so the nixpkgs error can easily read as "nixpkgs is being too strict" or "Discord is only insecure here", even though the underlying issue is upstream Discord shipping native code linked against EOL OpenSSL

I do think our reason here is better than generic warnings like "this app is proprietary" or "this app uses X11". This is an actual runtime dependency on an EOL crypto library. But humans are humans, and if users mostly experience this as another nixpkgs annoyance they need to bypass to run Discord, the warning becomes less useful as a warning

Possible options:

- Keep current behavior as-is
- Keep the warning, but document the Discord-specific reason somewhere visible (from a user POV), if possible
- Something else entirely?

I mainly want to avoid silently weakening the warning while also making the situation clearer for Discord users.

Maintainers:
@Artturin @Infinidoge @jopejoe1 @Scrumplex

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513122
