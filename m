From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Wed, 24 Dec 2025 13:41:16 +0000
Message-ID: <473273.rc2645716486@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.8924995cb46e@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.8924995cb46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2645716486
X-GitHub-Login: nikstur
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

I don't think we should make the prefix optional for all of these functions. Instead we should make it optional in the entrypoint (i.e. the CLI) and then pass the prefix (`"/"` or `""` when None) through the functions. This way we don't have to unwrap it again and again.
