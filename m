From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Thu, 18 Dec 2025 17:26:01 +0000
Message-ID: <435169.rc2631939839@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2631939839
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix

These become attributes of the derivation, which isn’t really needed. Suggest you move these to a `let`:

```nix
let
  system = stdenv.hostPlatform.system;
  platformSuffix = …;
  hash = …;
in

stdenv.mkDerivatiion …
```

To pick a somewhat random example, see [tigerbeetle](https://github.com/NixOS/nixpkgs/blob/7226744ce42f53a33254d749037c5c9c1228c5c4/pkgs/by-name/ti/tigerbeetle/package.nix#L9-L17).
