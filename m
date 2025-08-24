From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:04:46 +0000
Message-ID: <436160.rc2296559579@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296370672@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296370672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296559579
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  glib,
> +  networkmanager,
> +  makeDesktopItem,
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {

Oh no, octoprint is a mess... Please don't take that as reference, put this thing into its own python package *please*. Yes it is an extra file, but it will make this all WAY less cursed. ANd give better compat for multiple python versions at once.

Keep in mind the commit order would then be:
- maintainers: add ktechmidas
- python3Packages.nmcli: init at 1.5.0
- nmgui: init at 1.5.0
