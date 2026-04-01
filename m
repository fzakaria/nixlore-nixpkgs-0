From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 16:02:32 +0000
Message-ID: <504524.rc3023062779@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3023062779
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  installPhase =
> +    let
> +      sharedLib = if stdenv.hostPlatform.isDarwin then "libbase91.dylib" else "libbase91.so";
> +    in
> +    ''
> +      mkdir -p $out/lib $out/include
> +      cp ${sharedLib} libbase91.a $out/lib/
> +      cp base91.h $out/include/

Custom `installPhase` does not call `runHook preInstall`/`postInstall`. Adding these hooks improves compatibility with stdenv and package overrides that extend install behavior. (Optional but recommended.)
```suggestion
    ''
      runHook preInstall
      mkdir -p $out/lib $out/include
      cp ${sharedLib} libbase91.a $out/lib/
      cp base91.h $out/include/
      runHook postInstall
```
