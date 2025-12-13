From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:48:59 +0000
Message-ID: <449089.rc2616378618@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616378618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -2,48 +2,90 @@
> [...]
> +    pyside-tools-rcc
> +    pyside-tools-uic
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  buildInputs = [ qt6.qtbase ];
> +
> +  dependencies = with python3.pkgs; [

There seems to be some build-system dependencies in here https://github.com/SasView/sasview/blob/8441d8a776cfb8a26ab64eef5c7207e078810088/pyproject.toml#L3-L22

Please double check that.
