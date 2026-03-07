From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Sat, 07 Mar 2026 16:20:27 +0000
Message-ID: <497181.rc2900001601@nixpkgs.nixlore.dev>
In-Reply-To: <497181.patch.624509126271@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.patch.624509126271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2900001601
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    gradleFlagsArray+=(-DcommitId=$(cat .commit-hash))
> +  '';
> +
> +  # running the checkPhase replaces the .jar produced by the buildPhase, and leads to this error:
> +  # Exception in thread "main" java.lang.NoClassDefFoundError: kotlin/jvm/internal/Intrinsics
> +  # 	at org.pkl.lsp.cli.Main.main(Main.kt)
> +  # Caused by: java.lang.ClassNotFoundException: kotlin.jvm.internal.Intrinsics
> +  doCheck = false;

I think it could be helpful to run the tests anyway, except maybe after installing so we get the right output.

```suggestion
  # running the checkPhase replaces the .jar produced by the buildPhase, and leads to this error:
  # Exception in thread "main" java.lang.NoClassDefFoundError: kotlin/jvm/internal/Intrinsics
  # 	at org.pkl.lsp.cli.Main.main(Main.kt)
  # Caused by: java.lang.ClassNotFoundException: kotlin.jvm.internal.Intrinsics
  doCheck = false;
  
  doInstallCheck = true;
  postInstallCheck = ''
    gradle test
  '';
```
