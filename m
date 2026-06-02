From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 11:46:09 +0000
Message-ID: <527095.rc3340908640@nixpkgs.nixlore.dev>
In-Reply-To: <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3340908640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  torch,
> +
> +  # tests
> +  nvidia-ml-py,
> +  pytestCheckHook,
> +  torch-memory-saver,
> +}:
> +buildPythonPackage (finalAttrs: {

```suggestion
buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
```
