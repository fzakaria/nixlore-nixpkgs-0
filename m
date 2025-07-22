From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 20:18:01 +0000
Message-ID: <426525.rc2223743811@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2222447502@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2222447502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2223743811
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/assets.patch b/pkgs/by-name/ph/phira/assets.patch
> @@ -0,0 +1,19 @@
> [...]
> +index 7f9d4db..33c44bb 100644
> +--- a/prpr/src/core.rs
> ++++ b/prpr/src/core.rs
> +@@ -68,6 +68,14 @@ thread_local! {
> + }
> + 
> + pub fn init_assets() {
> ++    if let Ok(root_path) = std::env::var("PHIRA_ROOT") {

The wrapper script now is aware of `$XDG_DATA_HOME`.
