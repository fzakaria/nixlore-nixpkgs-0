From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 18:32:54 +0000
Message-ID: <575750.rc4317397806@nixpkgs.nixlore.dev>
In-Reply-To: <575750.rc4317183732@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev> <575750.rc4317183732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#discussion_r4317397806
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6707,18 +6707,19 @@ with pkgs;
>      ;
>  
>    # If this is updated, the default zls version should also be updated to match the default zig version.
> -  zig = zig_0_16;
> +  zig = zig_0_17;

> My 2 cents: this is kind of a big bump and could break a lot of user configurations. Anyone who uses `zig` will now be using zig 17 whereas previously they used 16. This does not seem like something that should go into an otherwise routine update of the zig language server.
> 
> But also idk how zig is typically updated? Has it always been wait for zls to get updated to the latest zig release then bump up the default zig version?

Afaik new zig and zls versions are usually added and made the default at the same time like in #509719. But because zls support for 0.17 was a bit more complicated I only added the new `zig_0_17` in #569523 without the corresponding `zls_0_17` and without bumping the defaults because they are supposed to be kept in sync.

For now I simply pinned all packages that started to fail to build to `zig_0_16`. I assume that the remaining packages that successfully build with 0.17 should also continue to work like before, but if that is not the case we can of course also do the same for the remaining dependents.

Regarding the default `zig` and `zls` attrs, IMO we should either keep them up to date (such that they point to the latest zig/zls versions, assuming both are available already) or remove them and effectively force everyone to be explicit about the version they want. Adding `{zig,zls}_latest` attrs in addition to `zig` and `zls` might also be an idea if there actually is a good reason to not keep the latter up to date, but right now I don't really see a need for that.
