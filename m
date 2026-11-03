From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: make reproducible
Date: Tue, 03 Nov 2026 13:41:15 +0000
Message-ID: <580430.rc4455440095@nixpkgs.nixlore.dev>
In-Reply-To: <580430.patch.35e623d4db62@nixpkgs.nixlore.dev>
References: <580430@nixpkgs.nixlore.dev> <580430.patch.35e623d4db62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430#discussion_r4455440095
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghidra/antlr-reproducible.nix b/pkgs/by-name/gh/ghidra/antlr-reproducible.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    openjdk
> +  ];
> +
> +  # ANTLR 3.5.2 embeds timestamps and iterates unordered sets in code generation.
> +  # Patch only the three affected classes; keep the rest of the JAR upstream.
> +  buildPhase = ''

There is an existing antlr3_5 package in https://github.com/NixOS/nixpkgs/blob/41f119f876f2e3b1d0b062082a5f857cf62e937c/pkgs/by-name/an/antlr3_5/package.nix . Open question: should the patches be lifted in that package? I'm not sure which approach works better. The patches don't look too invasive.
