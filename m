From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Tue, 24 Nov 2026 12:32:05 +0000
Message-ID: <585745.rc4680015335@nixpkgs.nixlore.dev>
In-Reply-To: <585745.rc4679765919@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.rc4679765919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4680015335
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -1,138 +1,141 @@
> [...]
> -    })
> -  ];
> +    postInstall = ''
> +      for tool in token cred assert; do
> +        ln -s ${libfido2-token2}/bin/fido2-$tool $out/bin/token2-fido2-$tool
> +      done
> +      ln -s ${token2-piv-tool}/bin/token2-piv-tool $out/bin/token2-piv-tool
> +    ''

The GUI looks for the helper next to its binary rather than searching PATH. Here's the relevant lookup in [upstream's fido.rs](https://github.com/token2/fido2-manage/blob/0.2.3/token2-piv-gui/src-tauri/src/fido.rs#L584-L592):
```rust
/// Locate the bundled token2-fido2-token(.exe) next to our own executable.
fn cli_path() -> R<std::path::PathBuf> {
    let dir = std::env::current_exe().map_err(|e| e.to_string())?
        .parent().ok_or("no exe dir")?.to_path_buf();
    let name = if cfg!(windows) { "token2-fido2-token.exe" } else { "token2-fido2-token" };
    let p = dir.join(name);
    if p.exists() { Ok(p) } else { Err(format!("{name} not found next to the app")) }
}
```
The patched libfido2 installs the helper as `fido2-token`, so the symlink gives it the name and location the GUI expects without patching the Rust code.

Adding it to the existing GTK wrapper's PATH would only work if we also changed that lookup in the rust code to search PATH.

The other symlinks serve a different purpose: they expose the documented standalone commands `token2-fido2-cred`, `token2-fido2-assert`, and `token2-piv-tool`. Adding their directories to the GUI PATH wouldn't make those commands available from the user's shell. And upstream packages them alongside the GUI.
