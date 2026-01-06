From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 13:58:59 +0000
Message-ID: <477297.rc2665018858@nixpkgs.nixlore.dev>
In-Reply-To: <477297.rc2663617868@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev> <477297.rc2663617868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#discussion_r2665018858
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-language-server/package.nix b/pkgs/by-name/cm/cmake-language-server/package.nix
> @@ -11,7 +11,15 @@
>    versionCheckHook,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  pythonPackages = python3Packages.overrideScope (

> No.

I'm sorry, but this is ridiculous. Kira has asked genuine technical questions and you dismiss them with a simple "no," without any justification, explanation, or discussion.

I don't think this discussion is "resolved" because no _discussion_ has happened yet.

---


> I also think `pygls_1` should just be pinned to always use `lsprotocol_2023` since it won't work without it.

IIUC, we don't pin specific versions within the python packages set as it is likely to result in PYTHONPATH/import shadowing.

Any given (overridden) python packages set must consistently use the same version of each module. If multiple versions of the same module are on the PYTHONPATH, python will only ever resolve one of them anyway.

This is why we use the pattern of marking python packages conditionally broken, and using a bespoke overridden python package set in the top-level package.


> which would've previously been caught by `pythonCatchConflictsHook`

Are you implying that `overrideScope` somehow bypasses or breaks `pythonCatchConflictsHook`? That seems concerning...
