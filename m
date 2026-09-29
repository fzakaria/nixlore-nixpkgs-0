From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 23:16:13 +0000
Message-ID: <557438.rc4139283938@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139283938
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  ];
> +
> +  checkFlags = [
> +    # This test conflicts with the writableTmpDirAsHomeHook, since now the
> +    # directory it picks is going to be inside a temp path and will therefore
> +    # be censored.
> +    "-skip=TestSanitizeMessageDoesntCensorPathsSimilarToTmp"
> +  ];

```suggestion
  __darwinAllowLocalNetworking = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  doInstallCheck = true;
```
Local networking is needed on darwin for this test: `TestRunServePersistListenBindFailureDoesNotWriteWebConfig`

The skipped test can be dropped with the patch.

The version check is generally a good idea and should work here.
