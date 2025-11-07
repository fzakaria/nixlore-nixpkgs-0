From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swh: unbreak
Date: Fri, 07 Nov 2025 20:51:32 +0000
Message-ID: <458890.rc2505468755@nixpkgs.nixlore.dev>
In-Reply-To: <458890.patch.cd91d4bb11f5@nixpkgs.nixlore.dev>
References: <458890@nixpkgs.nixlore.dev> <458890.patch.cd91d4bb11f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458890#discussion_r2505468755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
> @@ -36,15 +36,6 @@ buildPythonPackage rec {
>      hash = "sha256-baUUuYFapBD7iuDaDP8CSR9f4glVZcS5qBpZddVf7z8=";
>    };
>  
> -  patches = [
> -    # To be removed at the next release
> -    # See https://gitlab.softwareheritage.org/swh/devel/swh-scanner/-/merge_requests/160
> -    (fetchpatch {
> -      url = "https://gitlab.softwareheritage.org/swh/devel/swh-scanner/-/commit/0eb273475826b0074844c7619b767c052562cfe4.patch";

That patch is in upstream's main branch but hasn't made it to any release yet. The only reason we can remove it is that the tests are now disabled.
