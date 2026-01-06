From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 06 Jan 2026 20:45:28 +0000
Message-ID: <475183.rc2666240712@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2666240712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/aqua.nix b/pkgs/applications/editors/jetbrains/ides/aqua.nix
> @@ -0,0 +1,66 @@
> [...]
> +    };
> +    x86_64-darwin = {
> +      url = "https://download.jetbrains.com/aqua/aqua-2024.3.2.dmg";
> +      sha256 = "423d492e9849beb7edbbd1771650a04e8df9f469bf1789b41bc5878c84cee393";
> +    };
> +    aarch64-darwin = {
> +      url = "https://download.jetbrains.com/aqua/aqua-2024.3.2-aarch64.dmg";
> +      sha256 = "43974cdbbb71aaf5bfcfaf2cfd0e69e9920dda3973e64671936c1d52b267494d";

Other files are using SRI hashes, but this still has base64 encoding. Did it get missed when tweaking the update script?

EDIT: ah, I see all these instances are in _deprecated_ packages.
