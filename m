From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Tue, 10 Nov 2026 18:09:31 +0000
Message-ID: <584193.rc4528666280@nixpkgs.nixlore.dev>
In-Reply-To: <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4528666280
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    makeWrapper $out/opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --prefix PATH : ${lib.makeBinPath [ zenity ]} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
> +
> +    substituteInPlace $out/share/applications/Dungeondraft.desktop \
> +      --replace-fail /opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --replace-fail /opt/ $out/opt/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/share
    cp -R opt/Dungeondraft $out/share/dungeondraft
    cp -R usr/share/. $out/share/
    makeWrapper $out/share/dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
      --prefix PATH : ${lib.makeBinPath [ zenity ]}
    substituteInPlace $out/share/applications/Dungeondraft.desktop \
      --replace-fail /opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
      --replace-fail /opt/Dungeondraft/ $out/share/dungeondraft/
    runHook postInstall
  '';
```
