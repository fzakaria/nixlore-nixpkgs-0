From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sat, 05 Sep 2026 16:24:52 +0000
Message-ID: <559941.rc3941244011@nixpkgs.nixlore.dev>
In-Reply-To: <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3941244011
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +      DORA_BIN=$(find Projects/Linux/build -name dora-ssr -type f | head -1)
> +    fi
> +    install -Dm755 "$DORA_BIN" $out/libexec/dora-ssr
> +    cp -r Assets $out/share/dora-ssr/Assets
> +    install -Dm644 LICENSE.txt "$out/share/licenses/dora-ssr/LICENSE.txt"
> +    install -Dm644 LICENSES.3rdparty.md "$out/share/licenses/dora-ssr/LICENSES.3rdparty.md"
> +    install -Dm644 Source/3rdParty/spine/LICENSE "$out/share/licenses/dora-ssr/Spine-Runtimes-License"
> +    cat > $out/bin/dora-ssr <<EOF

Use wrapProgram or makeWrapper to do this
