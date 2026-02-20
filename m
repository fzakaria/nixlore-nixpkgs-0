From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 00:48:16 +0000
Message-ID: <488750.rc2830842695@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2830842695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/elastic-agent $out/bin
> +    cp -r $src/* $out/share/elastic-agent/
> +    ln -s $out/share/elastic-agent/elastic-agent $out/bin/elastic-agent
> +
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/elastic-agent $out/bin
    cp -r $src/* $out/share/elastic-agent/
    ln -s $out/share/elastic-agent/elastic-agent $out/bin/elastic-agent

    runHook postInstall
  '';

  meta = {
    description = "Elastic Agent";
    homepage = "https://www.elastic.co/elastic-agent";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    license = lib.licenses.elastic20;
    maintainers = [ lib.maintainers.rwyattwalker ];
  };
```
