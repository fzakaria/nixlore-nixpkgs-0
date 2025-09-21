From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:41:43 +0000
Message-ID: <445085.rc2366424805@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366424805
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation rec {
> +
> +  pname = "jetuml";
> +  version = "3.9";
> +
> +  src = fetchurl {
> +    url = "https://github.com/prmr/JetUML/releases/download/v${version}/JetUML-${version}.jar";

Should use `finalAttrs` rather than `rec` as it integrated with `callPackage`'s override fixpoint.
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {

  pname = "jetuml";
  version = "3.9";

  src = fetchurl {
    url = "https://github.com/prmr/JetUML/releases/download/v${finalAttrs.version}/JetUML-${finalAttrs.version}.jar";
```
