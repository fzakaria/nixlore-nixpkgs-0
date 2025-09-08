From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: add webcam support
Date: Mon, 08 Sep 2025 11:58:32 +0000
Message-ID: <440945.rc2330025352@nixpkgs.nixlore.dev>
In-Reply-To: <440945.patch.e2c10c636fee@nixpkgs.nixlore.dev>
References: <440945@nixpkgs.nixlore.dev> <440945.patch.e2c10c636fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440945#discussion_r2330025352
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -162,6 +167,21 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  # The bisq2.webcam-app package is for maintainers to test scanning QR codes.
> +  passthru.webcam-app = import ./webcam-app.nix {

this allows you to omit the inputs already in `pkgs`, you can then provide just the ones defined here
```suggestion
  passthru.webcam-app = callPackage ./webcam-app.nix {
```
