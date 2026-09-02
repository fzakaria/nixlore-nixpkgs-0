From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Wed, 02 Sep 2026 20:48:19 +0000
Message-ID: <553326.rc3918513886@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3918513886
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
> @@ -0,0 +1,96 @@
> [...]
> +  buildInputs = [
> +    glib
> +    dbus-glib
> +    json-glib
> +  ];
> +
> +  patches = [
> +    ../../li/libdbusmenu/requires-glib.patch

As per main-thread discussion, we cannot directly depend on paths outside of the by-name package's directory.

We either re-vendor the patch here, find an alternative approach (e.g. with `substituteInPlace`), or "share" the patch via a passthru attr on the base package.
