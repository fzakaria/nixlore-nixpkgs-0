From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix build on x86_64-darwin
Date: Sun, 19 Apr 2026 20:01:50 +0000
Message-ID: <511529.rc3107424186@nixpkgs.nixlore.dev>
In-Reply-To: <511529.patch.d78ec4a36b0c@nixpkgs.nixlore.dev>
References: <511529@nixpkgs.nixlore.dev> <511529.patch.d78ec4a36b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511529#discussion_r3107424186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -219,6 +215,10 @@ buildPythonPackage (finalAttrs: {
>      # KeyError: 'sentry.release'
>      "test_logs_attributes"
>      "test_logger_with_all_attributes"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  ++ lib.optionals (pythonAtLeast "3.14" && stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin) [
```
