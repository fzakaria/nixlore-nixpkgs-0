From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sat, 07 Mar 2026 18:11:20 +0000
Message-ID: <474608.rc2900172924@nixpkgs.nixlore.dev>
In-Reply-To: <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2900172924
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch b/pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/src/sandbox.rs
> +@@ -143,8 +143,7 @@ pub fn restrict_thread(downloader: &DashDownloader) -> Result<(), DashMpdError>
> +     rw_dirs.push(String::from(cwd.to_string_lossy()));
> +     trace!("Sandbox: allowing r+w filesystem access to directories {rw_dirs:?}");
> +     let mut rx_dirs = Vec::new();
> +-    rx_dirs.push(String::from("/usr"));
> +-    rx_dirs.push(String::from("/lib"));
> ++    rx_dirs.push(String::from("/nix"));

Nit: `builtins.storeDir`
