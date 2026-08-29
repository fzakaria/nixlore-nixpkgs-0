From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Sat, 29 Aug 2026 04:54:55 +0000
Message-ID: <557061.rc3885635693@nixpkgs.nixlore.dev>
In-Reply-To: <557061.patch.5b0311f77991@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev> <557061.patch.5b0311f77991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#discussion_r3885635693
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = "https://github.com/udem-dlteam/pnut";
> +    changelog = "https://github.com/udem-dlteam/pnut/releases/tag/pnut-${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    teams = [ lib.teams.ngi ];
> +    mainProgram = "pnut";
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-linux"

```suggestion
      "aarch64-darwin"
      "x86_64-linux"
      "i686-linux"
```

Everything builds fine on this, will just need to add the following above (because it doesn't recognise i686, only i386):
```nix
makeFlags = lib.optionals stdenv.hostPlatform.isi686 [
  "TARGET=Linux.i386"
];
```
