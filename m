From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Wed, 06 May 2026 21:15:13 +0000
Message-ID: <514080.rc3197541315@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.8f6bdd8b0b78@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.8f6bdd8b0b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3197541315
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -93,7 +93,7 @@ let
>      binFail = mkCase binCase "fail" true;
>      # Check that we can also override plain writeTextFile
>      textFileSuccess = textFileCase.overrideAttrs (_: {
> -      checkPhase = "true";
> +      postInstallCheck = true;

Found a loose end here.

```suggestion
      postInstallCheck = "true";
```
