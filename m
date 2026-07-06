From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.vectorchord: disable avx512vnni support
Date: Mon, 06 Jul 2026 16:06:39 +0000
Message-ID: <538998.rc3530328921@nixpkgs.nixlore.dev>
In-Reply-To: <538998.rc3530317186@nixpkgs.nixlore.dev>
References: <538998@nixpkgs.nixlore.dev> <538998.rc3530317186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538998#discussion_r3530328921
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -23,6 +24,17 @@ buildPgrxExtension (finalAttrs: {
>  
>    cargoHash = "sha256-IXOCzKJArNOcb/2TcJbLz1XdCquUpyF/cLHYU5vmlko=";
>  
> +  patches = lib.optional (stdenv.isLinux && stdenv.isx86_64) [

Ah you're right, I didn't think about other platforms because pgrx is broken on darwin. I'll remove that condition and also gate on the llvm version as talked about on Matrix.
