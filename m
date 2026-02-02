From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Mon, 02 Feb 2026 22:34:14 +0000
Message-ID: <485734.rc2756321509@nixpkgs.nixlore.dev>
In-Reply-To: <485734.rc2755553480@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev> <485734.rc2755553480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#discussion_r2756321509
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> ```nix
>   qmasterpassword-wayland = qmasterpassword.override {
> ```
> 
> otherwise you lose the `override` interface. Or was that fixed?

Yes, it's lost, this doesn't work for example:
```nix
qmasterpassword-wayland.override {
  x11Support = true;
}
```

Overriding the non-wayland one is still an option, but let's keep the top-level `callPackage`, it was also kept in https://github.com/NixOS/nixpkgs/pull/476463/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L10175-R10127.
