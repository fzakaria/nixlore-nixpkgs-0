From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-gui: migrate to by-name
Date: Tue, 02 Dec 2025 15:18:05 +0000
Message-ID: <466306.rc2581643998@nixpkgs.nixlore.dev>
In-Reply-To: <466306.patch.8b42439bdb2e@nixpkgs.nixlore.dev>
References: <466306@nixpkgs.nixlore.dev> <466306.patch.8b42439bdb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466306#discussion_r2581643998
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3389,10 +3389,6 @@ with pkgs;
>  
>    metasploit = callPackage ../tools/security/metasploit { };
>  
> -  mtr = callPackage ../tools/networking/mtr { };
> -
> -  mtr-gui = callPackage ../tools/networking/mtr { withGtk = true; };

imo `callPackage ./by-name/mt/mtr/package.nix { withGtk = true; }` would be more correct, because in your way overriding `mtr` will override `mtr-gui`, and `mtr-gui` doesn't have overriding interface
