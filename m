From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Sun, 29 Nov 2026 00:58:01 +0000
Message-ID: <584193.rc4729490639@nixpkgs.nixlore.dev>
In-Reply-To: <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4729490639
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} $out/share/dungeondraft/Dungeondraft.x86_64
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $out/share/dungeondraft/Dungeondraft.x86_64
> +    find $out/share/dungeondraft -name "*.so" -exec patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} {} +
> +  '';
> +
> +  meta = {
> +    homepage = "https://dungeondraft.net/";
> +    description = "Dungeondraft is a tabletop encounter map creation tool designed to draw aesthetic maps without the typical frustrations and time investment.";

```suggestion
    description = "Tabletop encounter map creation tool";
```
