From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 16:49:11 +0000
Message-ID: <341215.rc1755162842@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.df424faa4add@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.df424faa4add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755162842
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-manager/package.nix b/pkgs/by-name/qu/qubes-manager/package.nix
> @@ -0,0 +1,41 @@
> +{stdenv, fetchFromGitHub, python3, qt5}:
> +
> +let
> +  inherit (python3.pkgs) buildPythonApplication pyqt5 setuptools qubes-core-admin-client qasync pyaml lxml;
> +in
> +
> +buildPythonApplication rec {

```suggestion
buildPythonApplication {
```
As this file already has a top-level `let..in` statement, let's avoid `rec`. Ditto for other instances of `rec`.
