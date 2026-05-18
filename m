From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Mon, 18 May 2026 23:24:20 +0000
Message-ID: <500492.rc3262752168@nixpkgs.nixlore.dev>
In-Reply-To: <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
References: <500492@nixpkgs.nixlore.dev> <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492#discussion_r3262752168
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/package.nix b/pkgs/by-name/vi/vite-plus/package.nix

```suggestion
      for f in $out/git/*/Cargo.toml $out/git/*/crates/*/Cargo.toml; do
        if [ -f "$f" ]; then
          sed -i \
            -e 's/, artifact = "[^"]*"//g' \
            -e 's/, target = "target"//g' \
            -e 's|brush-parser = { git = "[^"]*", rev = "[^"]*" }|brush-parser = "0.3.0"|' \
            "$f"
        fi
      done
```
