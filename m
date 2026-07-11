From: "poe84it" <poe84it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Sat, 11 Jul 2026 03:12:19 +0000
Message-ID: <538842.rc3563015393@nixpkgs.nixlore.dev>
In-Reply-To: <538842.patch.34734785b751@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev> <538842.patch.34734785b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#discussion_r3563015393
X-GitHub-Login: poe84it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      "flash-0.0.6" = "sha256-hWMyaP1dELpeiB5lVBUD9kzXg3zOVlSd1EbI3ynjqzw=";
> +      "flycomp-1.1.0" = "sha256-6RDHZxEjXcaKyd2GqPwXhzhKP4HPx63bWBgsW6H8YG0=";
> +      "ratatui-0.30.0-beta.0" = "sha256-G100nZTaeFeq1UrZ+hQK2aggWO3yyhmWkvzUSJUr0+g=";
> +      "skim-4.6.0" = "sha256-cUSiXwEWUDZccbl3sts2DG4ZNzYExD9ra/VESv2u+Zs=";
> +    };
> +  };
> +
> +  doCheck = false;

Are we certain we want to proceed while skipping all tests?
If not, may I propose a more selective approach:
```diff
-  doCheck = false;
+  checkFlags = [
+    # docker_integration_tests fails
+    "--skip=test_bash_3_2_57"
+    "--skip=test_bash_4_4_18"
+    "--skip=test_bash_4_4_rc1"
+    "--skip=test_bash_5_0"
+    "--skip=test_bash_5_3"
+  ];
```
