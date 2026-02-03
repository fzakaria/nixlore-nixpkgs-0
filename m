From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.screeninfo: fix darwin build
Date: Tue, 03 Feb 2026 23:14:26 +0000
Message-ID: <478996.rc2761448968@nixpkgs.nixlore.dev>
In-Reply-To: <478996.patch.23e144bb23b4@nixpkgs.nixlore.dev>
References: <478996@nixpkgs.nixlore.dev> <478996.patch.23e144bb23b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478996#discussion_r2761448968
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
> @@ -25,9 +27,14 @@ buildPythonPackage rec {
>      hash = "sha256-TEy4wff0eRRkX98yK9054d33Tm6G6qWrd9Iv+ITcFmA=";
>    };
>  
> -  nativeBuildInputs = [ poetry-core ];
> +  build-system = [ poetry-core ];
>  
> -  postPatch = ''
> +  dependencies = lib.optionals (stdenv.isDarwin) [

```suggestion
  dependencies = lib.optionals (stdenv.hostPlatform.isDarwin) [
```
Sorry, missed this originally
