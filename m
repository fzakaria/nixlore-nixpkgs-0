From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 22:37:02 +0000
Message-ID: <599980.rc4864725486@nixpkgs.nixlore.dev>
In-Reply-To: <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4864725486
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209223702._JbI9zTLZKCD65deqkrH1dg245kYhT8gG6IXE-fS99E@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
>      }))
>  }
> 
> +fn read_inhibitors(toplevel: &Path) -> Result<BTreeMap<String, String>> {

You have written a method that, based on its type signature, should not panic—yet, given how you are using it, it will. Please don’t do that. It’s a code smell.
