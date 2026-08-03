From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: allow easily overriding manifest
Date: Mon, 03 Aug 2026 05:09:51 +0000
Message-ID: <545424.c5162528549@nixpkgs.nixlore.dev>
In-Reply-To: <545424@nixpkgs.nixlore.dev>
References: <545424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545424#issuecomment-5162528549
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of use while being notified if a pin is outdated:

```nix
        claude-code =
          let
            manifest = {
              version = "2.1.220";
              platforms.linux-x64 = {
                checksum = "674f61f20ff306f3100cf9200e4c36c4b70278b5bef2884549819b942a89c863";
              };
            };
          in
          lib.throwIf (lib.versionOlder manifest.version pkgs.claude-code.version)
            "claude-code is pinned to ${manifest.version} but nixpkgs has ${pkgs.claude-code.version}"
            (pkgs.claude-code.override { inherit manifest; });
```
