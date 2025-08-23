From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Sat, 23 Aug 2025 04:52:00 +0000
Message-ID: <435753.rc2295110016@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293740135@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293740135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2295110016
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs b/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs
> @@ -0,0 +1,382 @@
> [...]
> +use std::io::SeekFrom;
> +use std::io::{stdout, Write};
> +use std::os::unix::ffi::OsStrExt;
> +use std::os::unix::fs::symlink;
> +use std::path::{Component, Path, PathBuf};
> +use uuid::{uuid, Uuid};
> +
> +const VENTOY_UUID: Uuid = uuid!("20207777772e76656e746f792e6e6574");

@emilazy Do you suggest representing this as a `[u8; 16]`, maybe named `VENTOY_SIGNATURE` instead?
