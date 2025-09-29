From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Mon, 29 Sep 2025 02:24:36 +0000
Message-ID: <445935.c3344633699@nixpkgs.nixlore.dev>
In-Reply-To: <445935@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#issuecomment-3344633699
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested with 0.10.1 and I'm running into a new issue now. I think this is actually the same issue that @brady444 mentioned in https://github.com/GDQuest/GDScript-formatter/issues/74#issuecomment-3341338907. The `.gitattributes` file is blocking all files outside of `addons/` in tar/zip archives. That's perfect for the Godot asset library, but unfortunately it means the archive downloaded by nix doesn't have any of the source files it needs. Here is the error I'm now getting:
```
error: builder for '/nix/store/91gmj1x7awnw3pb1q469v4c6gdj17m2h-gdscript-formatter-0.10.1-vendor-staging.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/chsmdrf8wjsh0jd9lbyyci9l2idc3p4f-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 336, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 127, in create_vendor_staging
       >     cargo_lock_toml = load_toml(lockfile_path)
       >   File "/nix/store/ccsdg9v45d3lxygymvh99x5h7gwd47g3-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 23, in load_toml
       >     with open(path, "rb") as f:
       >          ~~~~^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
       For full logs, run:
         nix log /nix/store/91gmj1x7awnw3pb1q469v4c6gdj17m2h-gdscript-formatter-0.10.1-vendor-staging.drv
error: 1 dependencies of derivation '/nix/store/khr69aynq79gwqd0ip3dz5jgd6nir60j-gdscript-formatter-0.10.1-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f9ppzin66lw4insy58ibjp0ddg7l9r9s-gdscript-formatter-0.10.1.drv' failed to build
```
And here are the contents of the referenced source in the nix store:
```
> tree /nix/store/chsmdrf8wjsh0jd9lbyyci9l2idc3p4f-source
/nix/store/chsmdrf8wjsh0jd9lbyyci9l2idc3p4f-source
└── addons
    └── GDQuest_GDScript_formatter
        ├── install_and_update.gd
        ├── menu.gd
        ├── plugin.cfg
        └── plugin.gd

3 directories, 4 files
```
