From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: fix gsettings schemas (#464318)
Date: Mon, 24 Nov 2025 02:50:18 +0000
Message-ID: <464321.rc2554538052@nixpkgs.nixlore.dev>
In-Reply-To: <464321.rc2554489931@nixpkgs.nixlore.dev>
References: <464321@nixpkgs.nixlore.dev> <464321.rc2554489931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464321#discussion_r2554538052
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix

Add `dontWrapGApps = true;`, put wrapping in `preFixup`:

```
    makeWrapper $out/lib/PicoScope.GTK $out/bin/picoscope \
      --set LD_LIBRARY_PATH "$out/lib:${libraryPath}" \
      --set GDK_PIXBUF_MODULE_FILE "${gdkLoadersCache}" \
      --set GIO_MODULE_DIR "${glib.out}/lib/gio/modules" \
      --set SSL_CERT_DIR "${cacert}/etc/ssl/certs" \
      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
      ''${gappsWrapperArgs[@]}
```
