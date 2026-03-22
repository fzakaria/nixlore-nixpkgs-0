From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizql: init at 1.7.2
Date: Sun, 22 Mar 2026 11:01:22 +0000
Message-ID: <502041.rc2971383195@nixpkgs.nixlore.dev>
In-Reply-To: <502041.rc2971083800@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev> <502041.rc2971083800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041#discussion_r2971383195
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wizql/package.nix b/pkgs/by-name/wi/wizql/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      }
> +    else if with stdenvNoCC.hostPlatform; (isLinux && isx86_64) then
> +      {
> +        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_amd64.deb";
> +        hash = "sha256-sapf4RX+BCG+IlPcW4gwrFFSF3hEI95RRyZCEshXb0g=";
> +      }
> +    else
> +      throw "Unsupported platform"

You can have both.
```suggestion
    let sources = {
      "aarch64-darwin" = {
        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_aarch64.app.tar.gz";
        hash = "sha256-/1q/918yhJal8MAT1SmGrnZ3//oEKYJCLaGahk3IvKA=";
      };
      "x86_64-darwin" = {
        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_x64.app.tar.gz";
        hash = "sha256-Clrk4tUZPdWTuYt5qSG0kwUejdfeAu8uACIG4aCbQNQ=";
      };
      "aarch64-linux" = {
        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_arm64.deb";
        hash = "sha256-EgrU4fcVjk3CJ9Wl5FDmGRyV/q1bqFQuJqJHc0U4Gn4=";
      };
      "x86_64-linux" = {
        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_amd64.deb";
        hash = "sha256-sapf4RX+BCG+IlPcW4gwrFFSF3hEI95RRyZCEshXb0g=";
      };
    };
    in
    sources."${stdenvNoCC.hostPlatform.system}"
```
