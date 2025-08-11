From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feyngame: init at 3.0.0
Date: Mon, 11 Aug 2025 11:02:02 +0000
Message-ID: <432696.rc2266353938@nixpkgs.nixlore.dev>
In-Reply-To: <432696.patch.d587dd97fef8@nixpkgs.nixlore.dev>
References: <432696@nixpkgs.nixlore.dev> <432696.patch.d587dd97fef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432696#discussion_r2266353938
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    git
> +    jdk
> +    desktop-file-utils
> +  ];
> +  buildInputs = [ jre ];

```suggestion
  postPatch = ''
    patchShebangs buildfile
  '';

  nativeBuildInputs = [
    git
    jdk
    desktop-file-utils
  ];

  buildInputs = [ jre ];

  # The build script includes both building and installing steps
  dontBuild = true;

  env.OSTYPE = "${if stdenvNoCC.hostPlatform.isDarwin then "darwin" else "linux-gnu"}";

  installPhase = ''
    runHook preInstall

    ./buildfile -i "$out"

    runHook postInstall
  '';
```

Cleanup
