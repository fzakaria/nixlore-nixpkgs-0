From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: 0.17.0 -> 0.21.0
Date: Mon, 02 Nov 2026 15:50:06 +0000
Message-ID: <581703.rc4444481447@nixpkgs.nixlore.dev>
In-Reply-To: <581703.patch.bb3a6f02160a@nixpkgs.nixlore.dev>
References: <581703@nixpkgs.nixlore.dev> <581703.patch.bb3a6f02160a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581703#discussion_r4444481447
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
> @@ -70,59 +68,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    })
> -  ];
> +  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
> +  postPatch = ''
> +    substituteInPlace Cargo.toml \
> +      --replace-fail $'egui_demo_lib = { git = "https://github.com/storytold/egui.git", rev = "6d518fc799681571963842f95b55a6b68431b15a" }\n' "" \
> +      --replace-fail $'egui_inspection = { git = "https://github.com/storytold/egui.git", rev = "6d518fc799681571963842f95b55a6b68431b15a" }\n' "" \
> +      --replace-fail $'egui_system_font_provider = { git = "https://github.com/storytold/egui.git", rev = "6d518fc799681571963842f95b55a6b68431b15a" }\n' ""

```suggestion
    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
```

The `substituteInPlace` hardcodes the egui rev, so it'll break on every bump. Maybe a `sed` on the crate names would be better here. What do you think?
