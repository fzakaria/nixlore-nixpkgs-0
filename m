From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Sat, 13 Dec 2025 21:50:41 +0000
Message-ID: <448353.rc2616549189@nixpkgs.nixlore.dev>
In-Reply-To: <448353.patch.126d5152ba43@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev> <448353.patch.126d5152ba43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#discussion_r2616549189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,69 +1,70 @@
> [...]
> -  passthru = {
> -    inherit components mpi;
> +  src = fetchFromGitHub {
> +    owner = "glotzerlab";
> +    repo = "hoomd-blue";
> +    tag = "v${version}";
> +    hash = "sha256-dmDBAJU6FxMQXuMO+nE1yzOY1m6/x43eH3USBQNVu8A=";
> +    fetchSubmodules = true;

I am really not happy how they forked libraries and used them as submodules without any significant changes https://github.com/glotzerlab/hoomd-blue/blob/trunk/.gitmodules . Some of them are multiple years out of date.
