From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixtool: init at 0-unstable-2025-07-07
Date: Mon, 18 Aug 2025 11:17:50 +0000
Message-ID: <428699.rc2282106999@nixpkgs.nixlore.dev>
In-Reply-To: <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
References: <428699@nixpkgs.nixlore.dev> <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428699#discussion_r2282106999
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixtool/package.nix b/pkgs/by-name/mi/mixtool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Helper for easily working with jsonnet mixins";
> +    homepage = "https://github.com/monitoring-mixins/mixtool";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ arikgrahl ];
> +    mainProgram = "mixtool";
> +  };
> +})

```suggestion
buildGoModule {
  pname = "mixtool";
  version = "0-unstable-2025-07-07";

  src = fetchFromGitHub {
    owner = "monitoring-mixins";
    repo = "mixtool";
    rev = "1abe34c3187d53b795d0474535b476bc9b7500c3";
    hash = "sha256-RRoz5Kp/IGkUD6XVK70+k4L05rYqhkqh6LpopihyEd8=";
  };

  vendorHash = "sha256-o9HNcq7XHXH/s6UthYADsktGh9NjgC1rVPbGP11Cfc0=";

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "Helper for easily working with jsonnet mixins";
    homepage = "https://github.com/monitoring-mixins/mixtool";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ arikgrahl ];
    mainProgram = "mixtool";
  };
}
```

`finalAttrs` is unused
