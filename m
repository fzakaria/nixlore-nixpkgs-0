From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_masterpdfeditor:_5.9.89_=E2=86=92_5.9.90?=
Date: Wed, 23 Jul 2025 18:23:36 +0000
Message-ID: <426791.rc2226334568@nixpkgs.nixlore.dev>
In-Reply-To: <426791.rc2220444663@nixpkgs.nixlore.dev>
References: <426791@nixpkgs.nixlore.dev> <426791.rc2220444663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426791#discussion_r2226334568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
> @@ -77,7 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = writeShellScript "update-masterpdfeditor" ''
>      latestVersion=$(curl -s https://code-industry.net/downloads/ | grep -A1 "fa-linux" | grep -oP 'Version\s+\K[\d.]+' | head -n 1)
>      ${lib.getExe nix-update} masterpdfeditor --version $latestVersion --system x86_64-linux
> -    ${lib.getExe' common-updater-scripts "update-source-version"} masterpdfeditor $latestVersion --system=aarch64-linux --ignore-same-version
> +    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . masterpdfeditor.src.url --system aarch64-linux)))
> +    ${lib.getExe' common-updater-scripts "update-source-version"} masterpdfeditor $latestVersion $hash --system=aarch64-linux --ignore-same-version
>    '';

Thank you! I included this approach in the PR and added you as co-author. 

Can confirm I can update both hashes on my aarch64-linux machine.
