From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {linyaps-box, linyaps}: init
Date: Sun, 21 Sep 2025 07:58:21 +0000
Message-ID: <442883.rc2366064507@nixpkgs.nixlore.dev>
In-Reply-To: <442883.rc2362800260@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev> <442883.rc2362800260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883#discussion_r2366064507
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linyaps/fix-host-path.patch b/pkgs/by-name/li/linyaps/fix-host-path.patch
> @@ -0,0 +1,91 @@
> [...]
> +-        "/usr/share/fonts",
> +-        "/usr/share/icons",
> +-        "/usr/share/themes",
> +-        "/var/cache/fontconfig",
> ++    std::unordered_map<std::filesystem::path, std::string> statics{
> ++        { "/etc/machine-id", "" },
> ++        { "/usr/lib/locale", "" },
> ++        { "/var/cache/fontconfig", "" },

There is no need to delete it, this path is already present in the upstream code, and the fontconfig cachedir on NixOS also uses this path.https://github.com/NixOS/nixpkgs/blob/fe3fd1e6eb912d068abe3d040a8162fc68d67691/pkgs/development/libraries/fontconfig/default.nix#L63
