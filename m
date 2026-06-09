From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:19 +0000
Message-ID: <525997.rc3378155785@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155785
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/${python.sitePackages}"
> +    mkdir -p "$site/fdp_scan_lib"
> +
> +    cp "target/release/libfdp_scan_lib${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +       "$site/fdp_scan_lib/fdp_scan_lib.so"

The installed extension filename is hard-coded to `fdp_scan_lib.so`. Python extension modules typically need to match the interpreter’s extension suffix (often includes ABI tags), which Nix exposes as `python.extensionSuffix`. Using the interpreter-provided suffix improves compatibility across Python versions/builds and avoids relying on `.so` being accepted as a generic fallback.
