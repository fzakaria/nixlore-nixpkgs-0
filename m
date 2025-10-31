From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 09:10:02 +0000
Message-ID: <457116.rc2480636252@nixpkgs.nixlore.dev>
In-Reply-To: <457116.rc2480545124@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev> <457116.rc2480545124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480636252
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -354,6 +354,27 @@ self: super: {
>  }
>  ```
>  
> +You can define a custom postgresql extension with `postgresqlBuildExtension` for C and sql extensions, or the `buildPgrxExtension` for pgrx (rust) extensions. It is then possible to use postgresql's `callPackage` method to build the extension:

And reading this contribution guidelines (thanks for pointing its existence to me!), I should make my codeblocks self-contained and usable with `callPackage` whenever possible. I'll try to do that as well.



> (somehow this still reads the wrong way around imho - you _first_ use `callPackage`, and _then_ you have access to the builder function, right?)

I do the reverse in my head (and when I code): I first write the derivation then the `callPackage` line. For me it's more logical to explain how to write the derivation function, then how it should be called. That being said, I understand your point: it's not clear where `postgresqlBuildExtension` comes from until the following line. I'll try to make things clearer.
