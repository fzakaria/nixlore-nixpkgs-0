From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Sat, 24 Oct 2026 18:17:15 +0000
Message-ID: <577646.rc4368033448@nixpkgs.nixlore.dev>
In-Reply-To: <577646.patch.b59f70d5fbff@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev> <577646.patch.b59f70d5fbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646#discussion_r4368033448
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -47,8 +91,29 @@ buildPythonPackage rec {
>        ln -s ${tkgl}/lib/Tkgl* ${pkgDir}

Either of these will make it overrideable

```suggestion
      ln -s $tkgl/lib/Tkgl* ${pkgDir}
```

(^ will also require moving  `tkgl` from passthru to the package attrs)

```suggestion
      ln -s ${finalAttrs.passthru.tkgl}/lib/Tkgl* ${pkgDir}
```
