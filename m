From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Thu, 25 Dec 2025 09:53:15 +0000
Message-ID: <473273.rc2646811386@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2645716486@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2645716486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2646811386
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -7,9 +8,10 @@ use crate::{config::Config, fs::atomic_symlink};
>  /// Activate the system.
>  ///
>  /// This runs both during boot and during re-activation initiated by switch-to-configuration.
> -pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Result<()> {
> +pub fn activate(prefix: Option<&str>, toplevel: impl AsRef<Path>, config: &Config) -> Result<()> {

Right, that also works, I've done that now. So the change now is just to use `PathBuf::join` to avoid double path separators when constructing the paths.
