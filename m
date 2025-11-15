From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Sat, 15 Nov 2025 03:50:38 +0000
Message-ID: <458755.rc2529517246@nixpkgs.nixlore.dev>
In-Reply-To: <458755.patch.f3a46097839a@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.patch.f3a46097839a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2529517246
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -142,6 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pythonImportsCheck = [ "dartpy" ];
>  
> +  # fix build error on darwin identifier 'xxx' preceded by whitespace in a literal operator declaration is deprecated
> +  CXXFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin [ "-Wno-deprecated-literal-operator" ];

```suggestion
  CXXFLAGS = lib.optionalString stdenv.cc.isClang [ "-Wno-deprecated-literal-operator" ];
```
