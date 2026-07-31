From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uncharles: init at 0.1.0
Date: Fri, 31 Jul 2026 06:50:54 +0000
Message-ID: <521315.rc3688609909@nixpkgs.nixlore.dev>
In-Reply-To: <521315.patch.a0d2b652520a@nixpkgs.nixlore.dev>
References: <521315@nixpkgs.nixlore.dev> <521315.patch.a0d2b652520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521315#discussion_r3688609909
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uncharles/package.nix b/pkgs/by-name/un/uncharles/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "automata-atelier";
> +    tag = "uncharles-v${version}";
> +    hash = "sha256-P3h/OtGga8lkSQs/OFky8Ik5S+EFEeNEmvjVaZiMArs=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

```suggestion
  cargoHash = "";
```
This way we do not need to copy the Cargo.lock into nixpkgs. (rebuild to get the correct cargoHash value)
