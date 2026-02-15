From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 3.1.6 -> 4.0.3
Date: Sun, 15 Feb 2026 15:49:01 +0000
Message-ID: <490401.c3904717604@nixpkgs.nixlore.dev>
In-Reply-To: <490401@nixpkgs.nixlore.dev>
References: <490401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490401#issuecomment-3904717604
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had more of a conversation with claude, and it made two suggestions that seem useful:

- there's a manpage to install
- the wrapper binary that's ending up in bin doesn't need to pollute the global namespace. 

```

  --- a/pkgs/by-name/be/bear/package.nix
  +++ b/pkgs/by-name/be/bear/package.nix
  @@ -2,12 +2,22 @@
     lib,
     fetchFromGitHub,
     rustPlatform,
  +  installShellFiles,
     lld,
   }:

   rustPlatform.buildRustPackage (finalAttrs: {
  @@ -17,6 +17,7 @@

     nativeBuildInputs = [
  +    installShellFiles
       lld
     ];

  +  postInstall = ''
  +    # wrapper should not end up on path
  +    install -d $out/libexec/bear
  +    mv $out/bin/wrapper $out/libexec/bear/wrapper
  +
  +    installManPage man/bear.1
  +  '';
  +
     # Functional tests use loopback networking.
     __darwinAllowLocalNetworking = true;
```
     
I made these changes locally and things still seem to work.
