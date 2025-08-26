From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyautogui: Run the checkPhase only for Linux
Date: Tue, 26 Aug 2025 16:29:36 +0000
Message-ID: <433084.rc2301533269@nixpkgs.nixlore.dev>
In-Reply-To: <433084.rc2273871904@nixpkgs.nixlore.dev>
References: <433084@nixpkgs.nixlore.dev> <433084.rc2273871904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433084#discussion_r2301533269
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -25,11 +26,12 @@ buildPythonPackage {
>      hash = "sha256-R9tcTqxUaqw63FLOGFRaO/Oz6kD7V6MPHdQ8A29NdXw=";
>    };
>  
> -  nativeCheckInputs = [
> +  doCheck = stdenv.hostPlatform.isLinux;

Done
