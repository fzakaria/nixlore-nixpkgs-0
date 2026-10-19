From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 18:09:21 +0000
Message-ID: <575750.rc4317183732@nixpkgs.nixlore.dev>
In-Reply-To: <575750.patch.ab963cd4619c@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev> <575750.patch.ab963cd4619c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#discussion_r4317183732
X-GitHub-Login: evanwporter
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

My 2 cents: this is kind of a big bump and could break a lot of user configurations. Anyone who uses `zig` will now be using zig 17 whereas previously they used 16. This does not seem like something that should go into an otherwise routine update of the zig language server.

But also idk how zig is typically updated? Has it always been wait for zls to get updated to the latest zig release then bump up the default zig version?
