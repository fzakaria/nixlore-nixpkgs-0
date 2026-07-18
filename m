From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Sat, 18 Jul 2026 16:52:56 +0000
Message-ID: <540834.rc3608780053@nixpkgs.nixlore.dev>
In-Reply-To: <540834.patch.2597a6b7e5f4@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev> <540834.patch.2597a6b7e5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#discussion_r3608780053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
> +
> +    wrapProgram $out/bin/spectral \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
> +      --set FONTCONFIG_FILE "${makeFontsConf { fontDirectories = [ jetbrains-mono ]; }}"
> +
> +    wrapProgram $out/bin/spectral-daemon \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \

Please only set the libraries that are absolutely necessary to LD_LIBRARY_PATH, not all buildInputs
