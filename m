From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Wed, 09 Dec 2026 09:43:52 +0000
Message-ID: <596864.rc4854500159@nixpkgs.nixlore.dev>
In-Reply-To: <596864.patch.14ebb885b7ca@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev> <596864.patch.14ebb885b7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864#discussion_r4854500159
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch b/pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch
> @@ -0,0 +1,13 @@
> [...]
> + ///
> + /// Same as [`download`] for callers that don't have bundler [`Settings`].
> + pub fn download_for_target(target: &str, tools_path: &Path) -> crate::Result<Option<PathBuf>> {
> ++  // A plugin built from source, for builds without network access.
> ++  if let Some(plugin) = std::env::var_os("TAURI_BUNDLER_GST_PLUGIN_PATH") {
> ++    return Ok(Some(PathBuf::from(plugin)));
> ++  }
> +   let (arch, hash) = if target.starts_with("x86_64") {

What if we just fully skip this plugin bundling? Is `Ok(None)` and acceptable result for the code?
Our nix gstreamer library bundling (in gappsWrapper) should pick up the plugin anyway, right?

Do you know of a working packaged tauri app that uses the asset protocol? The ones I integrated the plugin for just switched to workarounds, as NixOS was the only distro shipping the plugin.
