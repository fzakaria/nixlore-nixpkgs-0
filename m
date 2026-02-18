From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Wed, 18 Feb 2026 03:03:29 +0000
Message-ID: <480738.rc2820109626@nixpkgs.nixlore.dev>
In-Reply-To: <480738.patch.39552aec52cd@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.patch.39552aec52cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2820109626
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage {
>    pname = "python-etcd";
> -  version = "0.5.0-unstable-2023-10-31";
> +  version = "0.5.0-unstable-2024-08-09";

Version is incorect, correct is 0.4.5-unstable-2024-08-09. Also please add 
```nix
passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
so updates will be automatic
