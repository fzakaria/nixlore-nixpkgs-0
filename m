From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: buildGo125Module -> buildGoModule where trivial
Date: Tue, 10 Nov 2026 00:46:12 +0000
Message-ID: <557134.rc4519766723@nixpkgs.nixlore.dev>
In-Reply-To: <557134.patch.91fb157da091@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev> <557134.patch.91fb157da091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134#discussion_r4519766723
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
> @@ -14,6 +14,6 @@ buildTeleport {
>    cargoHash = "sha256-cjks+Gv4CdlqWaJFFeyFsIuc3KsE7A/1MEDQB36pTkk=";
>  
>    wasm-bindgen-cli = wasm-bindgen-cli_0_2_122;
> -  buildGoModule = buildGo125Module;
> +  buildGoModule = buildGoModule;

This broke `teleport_18` (after Go was upgraded in #570062) in a way that’s worth noting here in case it affects other packages. The dependency https://github.com/charlievieth/strcase panics at startup unless its Unicode tables exactly match the Go compiler's unicode.Version:

    panic: strcase.UnicodeVersion "15.0.0" != unicode.Version "17.0.0"

So the Go version must be pinned.

- #585741
