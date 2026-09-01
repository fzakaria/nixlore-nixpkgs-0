From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Tue, 01 Sep 2026 16:51:32 +0000
Message-ID: <507647.rc3906392148@nixpkgs.nixlore.dev>
In-Reply-To: <507647.patch.aef897c4c8b9@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev> <507647.patch.aef897c4c8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#discussion_r3906392148
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
> @@ -1,16 +1,25 @@
> [...]
> +buildGoModule.override { inherit go; } {
>    inherit (winboat) version src;
>    modRoot = "guest_server";
>    pname = "winboat-guest-server";
>    vendorHash = "sha256-vpBvSaqbbJ8sHNMm299z/3Qb7FKMWbr62amtKT3acYk=";
>  
>    env = {
> +    CGO_ENABLED = 0;

```suggestion

```

i don't think this is necessary if we build the compiler without cgo
