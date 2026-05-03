From: "infifox" <infifox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Sun, 03 May 2026 01:03:50 +0000
Message-ID: <514867.c4365086410@nixpkgs.nixlore.dev>
In-Reply-To: <514867@nixpkgs.nixlore.dev>
References: <514867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514867#issuecomment-4365086410
X-GitHub-Login: infifox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else waiting on this getting merged, I was able to get my build working by adding the following to my `flake.nix` to manually include this version:

```nix
wasm-bindgen-cli = pkgs.rustPlatform.buildRustPackage rec {
  pname = "wasm-bindgen-cli";
  version = "0.2.120";

  src = pkgs.fetchCrate {
    inherit pname version;
    hash = "sha256-Dkkx8Bhfk+y/jEz9Fzwytmv2N3Gj/7ST+5MlPRzzetU=";
  };

  cargoHash = "sha256-5Zu/Sh9aBMxB+KGC1MHWJAQ8PuE40M6lsenkpFEwJ6A=";

  nativeBuildInputs = [ pkgs.pkg-config ];
  buildInputs = with pkgs; [ openssl ];

  # Tests require a compiled .wasm artifact; skip them.
  doCheck = false;
};
```
