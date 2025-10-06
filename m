From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix native-image on darwin
Date: Mon, 06 Oct 2025 18:42:38 +0000
Message-ID: <448389.rc2407932895@nixpkgs.nixlore.dev>
In-Reply-To: <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev> <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389#discussion_r2407932895
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -217,14 +222,14 @@ let
>          $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld | fgrep 'Hello World'
>  
>          echo "Ahead-Of-Time compilation"
> -        $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:-CheckToolchain -H:+ReportExceptionStackTraces -march=compatibility HelloWorld
> +        $out/bin/native-image -H:+ReportExceptionStackTraces -march=compatibility HelloWorld

reviewed in person; this was only here in the first place because it was written as a hack to fix the macOS build but not the actual *usability* of the tool.
