From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {linyaps-box, linyaps}: init
Date: Fri, 19 Sep 2025 12:56:35 +0000
Message-ID: <442883.rc2362800260@nixpkgs.nixlore.dev>
In-Reply-To: <442883.patch.cb2ef2c936fc@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev> <442883.patch.cb2ef2c936fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883#discussion_r2362800260
X-GitHub-Login: HHR2020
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

We don't have `/var/cache/fontconfig` on nixos host. Do we have a equivalent path on nixos? Or we just remove it since applications in the container can run without this path.
