From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sat, 25 Jul 2026 04:55:05 +0000
Message-ID: <545231.rc3649470201@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3649470201
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +}:
> +let
> +  info = lib.importJSON ./info.json;
> +
> +  dank-qml-common = fetchFromGitHub {

Fetching `dank-qml-common` separately shouldn't be needed here. It's a submodule of the `dms-greeter` repository, you can simply `fetchSubmodules = true;` when you fetch it. That will also remove the dependency on that custom update script and `info.json`.
