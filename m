From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix build on Darwin
Date: Mon, 22 Dec 2025 16:39:33 +0000
Message-ID: <472722.rc2640490414@nixpkgs.nixlore.dev>
In-Reply-To: <472722.rc2638024509@nixpkgs.nixlore.dev>
References: <472722@nixpkgs.nixlore.dev> <472722.rc2638024509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472722#discussion_r2640490414
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -197,7 +198,10 @@ stdenv.mkDerivation rec {
>  
>    nativeInstallCheckInputs = [
>      versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/darktable-cli";

Because, at least on the Mac [community builder](https://nix-community.org/community-builders/) (which has no display support), `darktable --version` seems to hang forever. I had thought this was intended, but it does work on Linux, and I just bisected it. The commit that broke this on Darwin was 11c738bae485c60a87e952a589cd769783ce3748.

Not sure what might have caused this. Any ideas?
