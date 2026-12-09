From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 23:44:30 +0000
Message-ID: <599980.rc4865385666@nixpkgs.nixlore.dev>
In-Reply-To: <599980.rc4864725486@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.rc4864725486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4865385666
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
>      }))
>  }
> 
> +fn read_inhibitors(toplevel: &Path) -> Result<BTreeMap<String, String>> {

I'm not sure where you see the potential panic here? All errors are just propagated.
