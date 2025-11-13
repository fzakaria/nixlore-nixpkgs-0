From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: november 2025 releases
Date: Thu, 13 Nov 2025 13:48:55 +0000
Message-ID: <461246.rc2523542880@nixpkgs.nixlore.dev>
In-Reply-To: <461246.rc2523478306@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev> <461246.rc2523478306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246#discussion_r2523542880
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix

The bootstrap SDKs are the binaries required to build the source-built SDK from scratch, which are usually one release behind.  These aren't exposed in the package set. The version is declared here:

https://github.com/dotnet/dotnet/blob/b0f34d51fccc69fd334253924abd8d6853fad7aa/global.json#L3

Most distros would use their own previous releases to do this, to avoid pulling in new external binaries each release.  We haven't set that up in nixpkgs, because it would likely involve something similar to bootstrap-tools, stored on tarballs.nixos.org.
