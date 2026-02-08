From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sun, 08 Feb 2026 02:46:26 +0000
Message-ID: <483252.rc2778408465@nixpkgs.nixlore.dev>
In-Reply-To: <483252.rc2778381437@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.rc2778381437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2778408465
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    substituteInPlace "$app/Contents/Info.plist" \
> +      --replace-fail "@version@" "${finalAttrs.version}"
> +
> +    cat > "$app/Contents/MacOS/DownKyi" <<'EOF'
> +    #! ${runtimeShell}
> +    exec "$out/bin/DownKyi" "$@"
> +    EOF
> +    chmod 755 "$app/Contents/MacOS/DownKyi"

changed to makeWrapper
