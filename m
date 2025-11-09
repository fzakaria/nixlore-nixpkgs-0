From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: override lua version of lux-cli
Date: Sun, 09 Nov 2025 21:13:35 +0000
Message-ID: <460158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460158
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to override lux-cli in nixpkgs to work with lua5.2 (for a future `buildLuxPackage` function). 

So I do 
`lux-cli = lux-cli.override { lua5_4 = lua; };` 
and added to `lux-cli` derivation this: 

```
  buildNoDefaultFeatures = true;
  # should contain the name of the lua interpreter
  buildFeatures= [
    # "lua5${lib.versions.minor lua5_4.version}"
    "lua52"
  ];
```

Now build fails with:

```
       >    Compiling mlua-sys v0.8.3
       > error: You can enable only one of the features: lua54, lua53, lua52, lua51, luajit, luajit52, luau
       >   --> /build/lux-cli-0.18.8-vendor/mlua-sys-0.8.3/build/main.rs:16:13
       >    |
       > 16 |             compile_error!("You can enable only one of the features: lua54, lua53, lua52, lua51, luajit, luajit52, luau");
       >    |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > error: could not compile `mlua-sys` (build script) due to 1 previous error

```

 i.e,  mlua-sys here  (doc at https://nixos.org/manual/nixpkgs/stable/#cargo-features )

@mrcjkb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460158
