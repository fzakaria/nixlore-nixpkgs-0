From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bring back support of version 1 of Codeium
Date: Tue, 23 Jun 2026 16:16:35 +0000
Message-ID: <534639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534639
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that version 1 and 2 are very different. Maybe we should keep both? Add `codeium_1` and maybe `codeium_2`? I'm not sure if we should, so I'm raising the issue here.

See issue in the plugin repo for the Neovim plugin: https://github.com/monkoose/neocodeium/issues/72

Current workarounds:

```bash
nix profile install github:NixOS/nixpkgs/nixos-25.11#codeium
```

Or:

```nix
codeium.overrideAttrs (old: rec {
  version = "1.46.3";
  src = fetchurl {
    name = "${old.pname}-${version}.gz";
    url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_linux_x64.gz";
    hash = "sha256-noZVrLvkiHP2H3+zWlgqRpKIFxdQzhjl/2XjRpuVYhs=";
  };
})
```

Pinging @anpin as they are the maintainer of the package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534639
