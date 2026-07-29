From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.systemd-python: switch to systemdLibs"
Date: Wed, 29 Jul 2026 19:56:42 +0000
Message-ID: <546971.rc3677654821@nixpkgs.nixlore.dev>
In-Reply-To: <546971.rc3674081931@nixpkgs.nixlore.dev>
References: <546971@nixpkgs.nixlore.dev> <546971.rc3674081931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546971#discussion_r3677654821
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systemd-python/default.nix b/pkgs/development/python-modules/systemd-python/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ systemdLibs ];
> +  buildInputs = [ systemd ];

Suggestion below. We hit this downstream (a NixOS VM test asserting `fail2ban` bans an IP after repeated HTTP 401s went red on the bump that pulled in #522372, with zero `Found <ip>` lines logged), so happy to have it documented in-tree.

For what it's worth, the relevant difference is that `systemdLibs` disables every journal compression codec — `nix eval` on the two `mesonFlags` sets shows `-Dzstd=disabled`, `-Dlz4=disabled`, `-Dxz=disabled` (plus `-Dbzip2`/`-Dzlib`/`-Dgcrypt`) against `enabled` for full `systemd`. I've kept the comment to that observable fact plus the symptom rather than asserting a precise root cause, since I haven't bisected which of those is decisive.
```suggestion
  # Not systemdLibs: journal reading silently returns no entries against it
  # (see https://github.com/NixOS/nixpkgs/issues/546650).
  buildInputs = [ systemd ];
```
