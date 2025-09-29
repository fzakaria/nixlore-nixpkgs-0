From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 04:28:52 +0000
Message-ID: <447061.rc2386655879@nixpkgs.nixlore.dev>
In-Reply-To: <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev> <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#discussion_r2386655879
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  electron,
> +}:
> +let
> +  version = "1.42.0";
> +  mainProgram = "OscGoesBrrr";
> +in
> +buildNpmPackage {

Lets remove this `let`-`in` block in favor of using `buildNpmPackage (finalAttrs: { ... })`. This pattern allow the values to be properly updated when applying  packages override

```nix
buildNpmPackage (finalAttrs: {
  pname = "oscgoesbrrr";
  version = "1.42.0";

  src = fetchFromGitHub {
    owner = "OscToys";
    repo = "OscGoesBrrr";
    tag = "release/${finalAttrs.version}";
    hash = "sha256-KRx8rMsQFU7dYmjO/JCjkUp2JheTkQ8sUT56Q0Q+p8E=";
  };

  # The rest of the derivation
})
````
