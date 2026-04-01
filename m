From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Wed, 01 Apr 2026 09:12:59 +0000
Message-ID: <502018.rc3020818252@nixpkgs.nixlore.dev>
In-Reply-To: <502018.patch.bc3ea32f034b@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev> <502018.patch.bc3ea32f034b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#discussion_r3020818252
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -104,17 +71,6 @@ stdenv.mkDerivation rec {
> [...]
> -    ln -s ${flatlaf} app/lib/flatlaf.jar
> -    ln -s ${lsp4j} java/mode/org.eclipse.lsp4j.jar
> -    ln -s ${lsp4j-jsonrpc} java/mode/org.eclipse.lsp4j.jsonrpc.jar
> -    ln -s ${gson} java/mode/gson.jar
> -    unzip -qo ${jna} -d app/lib/
> -    mv app/lib/{jna-5.10.0/dist/jna.jar,}
> -    mv app/lib/{jna-5.10.0/dist/jna-platform.jar,}
> -

deps.json should probably be regenerated after touching this, shouldn't it? (`nix run .#processing.mitmCache.updateScript` from the nixpkgs repo root dir)
