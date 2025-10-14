From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:13:38 +0000
Message-ID: <450821.rc2430176200@nixpkgs.nixlore.dev>
In-Reply-To: <450821.patch.5bdcd060ed65@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.patch.5bdcd060ed65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2430176200
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitLab,
> +  fetchpatch2,

Nit:
```suggestion
  fetchpatch,
```

`fetchpatch2` has some nasty pitfalls, including non-deterministic fetch output if the git server returns non-full indexes. So prefer `fetchpatch` when possible. You do have `fetchpatch` in some other changed files...
