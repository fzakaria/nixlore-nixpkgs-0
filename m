From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Sat, 07 Feb 2026 11:08:44 +0000
Message-ID: <483139.rc2777429237@nixpkgs.nixlore.dev>
In-Reply-To: <483139.patch.81b215a6ad45@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev> <483139.patch.81b215a6ad45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#discussion_r2777429237
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/0001-fix-unneccessary-reloads.patch b/pkgs/by-name/qu/quickshell/0001-fix-unneccessary-reloads.patch
> @@ -0,0 +1,23 @@
> [...]
> ++++ b/src/core/generation.cpp
> +@@ -172,12 +172,18 @@ void EngineGeneration::setWatchingFiles(bool watching) {
> + 		if (this->watcher == nullptr) {
> + 			this->watcher = new QFileSystemWatcher();
> + 
> ++			// note: not using canonicalFilePath() here on purpose,
> ++			//       since the path could be a link to the nix store
> ++			//       and the link might change

This has another problem which is symlinks outside of the store, which we do want to detect updates for.
e.g.
/nix/store/symlink -> /home/...
