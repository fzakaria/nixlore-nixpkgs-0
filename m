From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Mon, 09 Mar 2026 07:35:38 +0000
Message-ID: <497181.rc2903689270@nixpkgs.nixlore.dev>
In-Reply-To: <497181.rc2900001601@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.rc2900001601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2903689270
X-GitHub-Login: matdibu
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

done, thank you!

as an alternative, could I have done something like this?

```nix
doCheck = false;

doInstallCheck = true;
postInstallCheck = ''
  runPhase checkPhase
'';
```
