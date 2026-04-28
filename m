From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcld: 0.41.0 -> 0.55.0
Date: Tue, 28 Apr 2026 15:17:29 +0000
Message-ID: <514318.rc3155232978@nixpkgs.nixlore.dev>
In-Reply-To: <514318.patch.13cd7008d966@nixpkgs.nixlore.dev>
References: <514318@nixpkgs.nixlore.dev> <514318.patch.13cd7008d966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514318#discussion_r3155232978
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -43,9 +43,6 @@ buildGoModule (finalAttrs: {
>      ldflags+=" -X=github.com/temporalio/tcld/app.commit=$(cat COMMIT)"
>    '';
>  
> -  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
> -  patches = [ ./compgen.patch ];
> -

this patch isn't outdated, upstream still hasn't merged shell completion; please re-add the `patches` & update `compgen.patch` with the following contents:

```patch
diff --git a/app/app.go b/app/app.go
index a9c2dae9b7..23d1527a45 100644
--- a/app/app.go
+++ b/app/app.go
@@ -38,6 +38,7 @@
 			EnableDebugLogsFlag,
 		},
 		Commands: enabledCommands,
+		EnableBashCompletion: true,
 	}
 
 	return app, nil
diff --git a/compgen.patch b/compgen.patch
new file mode 100644
index 0000000000..e69de29bb2
```
