From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mlc:_3.9a_=E2=86=92_3.12?=
Date: Thu, 11 Dec 2025 15:22:46 +0000
Message-ID: <467387.rc2611014842@nixpkgs.nixlore.dev>
In-Reply-To: <467387.patch.96569caeb86f@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev> <467387.patch.96569caeb86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387#discussion_r2611014842
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
> @@ -19,19 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "${finalAttrs.meta.mainProgram} --help";
> +    version = "v${finalAttrs.version}";
> +  };
>  
> -  meta = with lib; {
> +  meta = with lib; rec {

```suggestion
  meta = rec {
```

Not completely on topic, but I'd remove the `with lib;` statement because of #208242 :)
