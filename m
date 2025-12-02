From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: 2.2.0 -> 2.8.1
Date: Tue, 02 Dec 2025 14:31:26 +0000
Message-ID: <467089.rc2581443414@nixpkgs.nixlore.dev>
In-Reply-To: <467089.patch.d262e41d2438@nixpkgs.nixlore.dev>
References: <467089@nixpkgs.nixlore.dev> <467089.patch.d262e41d2438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467089#discussion_r2581443414
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libappindicator ]}
      --prefix PATH : ${lib.makeBinPath [ rclone ]}
    )
 '';
```

I guess. But I'm not sure what is that `rclone-system`.

See if it still downloads
