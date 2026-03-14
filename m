From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Sat, 14 Mar 2026 11:02:55 +0000
Message-ID: <498641.rc2935122748@nixpkgs.nixlore.dev>
In-Reply-To: <498641.patch.82223c4e5c3e@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev> <498641.patch.82223c4e5c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#discussion_r2935122748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-storage/default.nix b/pkgs/development/python-modules/swh-storage/default.nix
> @@ -74,6 +75,8 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "swh.storage" ];
>  
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Can you please add a comment explaining why tests are disabled on darwin?
