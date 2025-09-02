From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust: replace-workspace-value fails for missing key
Date: Tue, 02 Sep 2025 09:20:15 +0000
Message-ID: <439477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439477
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `replace_key` function of `pkgs/build-support/rust/replace-workspace-values.py` fails if the Cargo.toml of a workspace member references a key which does not exist in the workspace manifest.

This is the case for the `revm` crates:
https://github.com/bluealloy/revm/blob/f9ebc5f6b923f2bbf5a363934605e80629c1cad7/crates/op-revm/Cargo.toml#L10

The `readme` item is not found in the workspace manifest. Cargo does not complain about this AFAIK.
However, `replace-workspace-values` does raise an error:

```
Patching /nix/store/7pbxqx3nr613jrrjqf8h56icqp5xrj8i-foundry-1.3.3-vendor/op-revm-8.1.0/Cargo.toml
Traceback (most recent call last):
  File "/nix/store/grcs3v93d2vzf02pxxlrnxxmazhd4a7p-replace-workspace-values/bin/replace-workspace-values>
    main()
    ~~~~^^
  File "/nix/store/grcs3v93d2vzf02pxxlrnxxmazhd4a7p-replace-workspace-values/bin/replace-workspace-values>
    changed |= replace_key(
               ~~~~~~~~~~~^
        workspace_manifest, crate_manifest["package"], "package", key
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/grcs3v93d2vzf02pxxlrnxxmazhd4a7p-replace-workspace-values/bin/replace-workspace-values>
    workspace_dep = workspace_manifest[section][key]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
KeyError: 'readme'
```


I'm looking into it and will open a PR when I figure it out.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439477
