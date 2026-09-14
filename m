From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Mon, 14 Sep 2026 01:14:30 +0000
Message-ID: <562711.c5657681531@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-5657681531
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to add rhythia to your system's package list already, (assuming you use flakes) do this:

add this input to your flake
```nix
nixpkgs-rhythia.url = "github:imnotpoz/nixpkgs/rhythia";
```

then add this to your package list
```nix
inputs.nixpkgs-rhythia.legacyPackages.${pkgs.stdenv.hostPlatform.system}.rhythia
```

do keep in mind that this will build `godot-mono` from source, on my machine with this cpu: `AMD Ryzen 9 5980HX (16) @ 5.03 GHz` the entire build including rhythia took almost exactly 30 minutes

there most likely be no changes to `godot-mono`, so if there's any updates to this PR and you update the input you nix most likely won't rebuild it, only rhythia
