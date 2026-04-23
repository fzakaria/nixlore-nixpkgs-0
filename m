From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: 8.2.0 -> 9.0.0
Date: Thu, 23 Apr 2026 01:40:08 +0000
Message-ID: <512430.rc3127835887@nixpkgs.nixlore.dev>
In-Reply-To: <512430.patch.5e26f5d37c1e@nixpkgs.nixlore.dev>
References: <512430@nixpkgs.nixlore.dev> <512430.patch.5e26f5d37c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512430#discussion_r3127835887
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix

```
 postPatch = ''
    substituteInPlace tools/CMakeLists.txt --replace "-Wl,--gc-sections" ""
'';
```

This patch can be removed, as the upstream has determined not to add these compilation parameters for darwin: https://github.com/simdutf/simdutf/commit/36e2d53e8f182ac47047a024db653407d28c9cb3
