From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:34:33 +0000
Message-ID: <600246.rc4870197782@nixpkgs.nixlore.dev>
In-Reply-To: <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev> <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246#discussion_r4870197782
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210093433.AY1HuiTyvVZmdBdmZlsbXV8wdXH0tkJwASqlzcutHlg@z>

> diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    substitute systemd/island-resource-guard.service.in \
> +      "$out/lib/systemd/user/island-resource-guard.service" \
> +      --replace-fail "@RESOURCE_GUARD_PY@" "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/code/resource_guard.py" \
> +      --replace-fail "/usr/bin/python3" "${pythonEnv}/bin/python3"
> +
> +    runHook postInstall
> +  '';
> +

`__structuredAttrs = true`, `doCheck = true` and `nativeCheckInputs = [ versionCheckHook ];` is missing
