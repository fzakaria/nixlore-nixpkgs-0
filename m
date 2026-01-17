From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Sat, 17 Jan 2026 15:16:59 +0000
Message-ID: <480935.rc2701216183@nixpkgs.nixlore.dev>
In-Reply-To: <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev> <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#discussion_r2701216183
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${version}"
> +  ];
> +

Consider adding version check:
```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
