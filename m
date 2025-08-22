From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 13:26:50 +0000
Message-ID: <435753.rc2293740135@nixpkgs.nixlore.dev>
In-Reply-To: <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2293740135
X-GitHub-Login: emilazy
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

This is clearly not a UUID, even by basic visual inspection. It decodes as a version 7 UUID, with a nonsense timestamp that claims to be from 3089, and a non‐specified, reserved variant.

We should not be using a UUID type to represent this non‐UUID, but I also just want to point out that not even correctly randomly generating their UUID signature designed for scanning in arbitrary memory is another example of Ventoy’s flagrant disregard for standards…
