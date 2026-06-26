From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 02:34:19 +0000
Message-ID: <534826.rc3478816893@nixpkgs.nixlore.dev>
In-Reply-To: <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3478816893
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +
> +  # Native libraries required by the JavaFX natives (libprism_es2.so,
> +  # libglassgtk3.so, libglass.so) that Bisq extracts from its bundled
> +  # javafx-graphics jar into ~/.openjfx/cache at runtime. Those .so files are
> +  # bare (no rpath), so every direct NEEDED library must be on LD_LIBRARY_PATH.
> +  # The set below is exactly the verified closure (readelf NEEDED + ldd
> +  # not_found=0). The zulu21 JavaFX JDK wrapper only contributes
> +  # cups/cairo/glib/gtk3/ffmpeg to LD_LIBRARY_PATH, which is insufficient.

This is very verbose. At the least the below change should be made.

```suggestion
  # Native libraries required by the JavaFX natives that Bisq extracts from its bundled
  # javafx-graphics jar into ~/.openjfx/cache at runtime. Those .so files are
  # bare (no rpath), so every direct NEEDED library must be on LD_LIBRARY_PATH.
  # The set below is exactly the verified closure (readelf NEEDED + ldd not_found=0).
```
