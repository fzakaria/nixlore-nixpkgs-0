From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Sun, 27 Jul 2025 22:16:43 +0000
Message-ID: <426830.rc2234152095@nixpkgs.nixlore.dev>
In-Reply-To: <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2234152095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  postPatch = ''
> +    sed -i '/bs4==/d' requirements.txt
> +  '';
> +
> +  pythonImportsCheck = [
> +    "cppman"
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";

```
