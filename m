From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Thu, 01 Jan 2026 16:00:24 +0000
Message-ID: <475139.c3703849946@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703849946
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sinelaw Building fresh in nix produces some warnings for me:
```
warning: unused import: `std::fs`
 --> src/services/process_limits.rs:9:5
  |
9 | use std::fs;
  |     ^^^^^^^
  |
  = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

warning: unused import: `std::path::PathBuf`
  --> src/services/process_limits.rs:11:5
   |
11 | use std::path::PathBuf;
   |     ^^^^^^^^^^^^^^^^^^

warning: unused variable: `cmd`
  --> src/services/process_limits.rs:27:36
   |
27 |     pub fn apply_to_command(&self, cmd: &mut tokio::process::Command) -> io::Result<()> {
   |                                    ^^^ help: if this is intentional, prefix it with an underscore: `_cmd`
   |
   = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `fresh-editor` (lib) generated 3 warnings (run `cargo fix --lib -p fresh-editor` to apply 2 suggestions)
warning: unused variable: `gpm_client`
   --> src/main.rs:624:9
    |
624 |         gpm_client,
    |         ^^^^^^^^^^ help: try ignoring the field: `gpm_client: _`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `fresh-editor` (bin "fresh" test) generated 1 warning
warning: `fresh-editor` (lib test) generated 3 warnings (3 duplicates)
```
is this something you want / can fix?
