From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: remove llfuse dependency; python313Packages.llfuse: drop
Date: Thu, 21 May 2026 12:15:16 +0000
Message-ID: <522185.rc3281046915@nixpkgs.nixlore.dev>
In-Reply-To: <522185.patch.670c599645c4@nixpkgs.nixlore.dev>
References: <522185@nixpkgs.nixlore.dev> <522185.patch.670c599645c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522185#discussion_r3281046915
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
> @@ -157,6 +157,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
>      description = "Deduplicating archiver with compression and encryption";
>      homepage = "https://www.borgbackup.org";
>      license = lib.licenses.bsd3;
> +    broken = stdenv.hostPlatform.isDarwin; # Added 2026-05-15, since the removal of llfuse

It's an optional dependency, no need to mark borgbackup broken.
