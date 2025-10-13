From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Mon, 13 Oct 2025 20:44:06 +0000
Message-ID: <451760.rc2427296942@nixpkgs.nixlore.dev>
In-Reply-To: <451760.rc2427243090@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev> <451760.rc2427243090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#discussion_r2427296942
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -76,10 +79,6 @@ python.pkgs.buildPythonApplication rec {
>    # Remove esptool and platformio from requirements
>    env.ESPHOME_USE_SUBPROCESS = "";
>  
> -  # esphome has optional dependencies it does not declare, they are
> -  # loaded when certain config blocks are used.
> -  # They have validation functions like:
> -  # - validate_cryptography_installed for the wifi component

Optional dependencies (was requirements_optional.txt) are now declared in requirements.txt by esphome as of this pr: https://github.com/esphome/esphome/pull/8582/
