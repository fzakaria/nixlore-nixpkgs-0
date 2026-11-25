From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakazo: init at 0.16.0
Date: Wed, 25 Nov 2026 11:53:36 +0000
Message-ID: <592919.rc4694478244@nixpkgs.nixlore.dev>
In-Reply-To: <592919.rc4693610101@nixpkgs.nixlore.dev>
References: <592919@nixpkgs.nixlore.dev> <592919.rc4693610101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592919#discussion_r4694478244
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rakazo/package.nix b/pkgs/by-name/ra/rakazo/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-RSdlRhKUXeJw3MdwwqwTCSqJQ2k8u2jHiid/4LYCLnQ=";
> +  };
> +
> +  contents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +

Done. Added the upstream-supported switch in the FHS profile, which `/etc/profile` sources before the app starts:

```nix
profile = ''
  export RAKAZO_DISABLE_AUTO_UPDATE=1
'';
```

I confirmed the variable is read by the shipped app (`RAKAZO_DISABLE_AUTO_UPDATE` is present in `resources/app.asar`), and the generated `/etc/profile` inside the FHS root contains the export, so the app never reaches `electron-updater`.
