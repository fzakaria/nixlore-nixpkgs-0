From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 00:47:58 +0000
Message-ID: <497406.rc2898549788@nixpkgs.nixlore.dev>
In-Reply-To: <497406.patch.69f9fe2c66ba@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.patch.69f9fe2c66ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898549788
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

Because of a change that was made in the package without updating the script, this needs to be changed to:
```suggestion
      hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url --type sha256 $link))
```
