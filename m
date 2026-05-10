From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 05:43:33 +0000
Message-ID: <514080.rc3214381407@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.8f6bdd8b0b78@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.8f6bdd8b0b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3214381407
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -92,13 +103,16 @@ let
>      binSucc = mkCase binCase "succ" true;
>      binFail = mkCase binCase "fail" true;
>      # Check that we can also override plain writeTextFile
> -    textFileSuccess = textFileCase.overrideAttrs (_: {
> +    textFilePostInstallCheckSucc- = textFileCase-postInstallCheck.overrideAttrs (_: {

Is the leading `-` intentional?
