From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 05:22:40 +0000
Message-ID: <534826.rc3479302770@nixpkgs.nixlore.dev>
In-Reply-To: <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479302770
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,260 @@
> [...]
> +      "--add-opens=javafx.controls/javafx.scene.control.skin=ALL-UNNAMED"
> +    ];
> +
> +  # JVM arguments added for nixpkgs, not present in the bisq source tree.
> +  nixpkgsJvmArgs =
> +    lib.concatStringsSep " " [
> +      # solving this error at application startup:
> +      # > class com.jfoenix.skins.JFXSpinnerSkin (in unnamed module @0x77ec78b9) cannot access class com.sun.javafx.scene.NodeHelper (in module javafx.graphics) because module javafx.graphics does not export com.sun.javafx.scene to unnamed module @0x77ec78b9

This and below errors could probably be condensed into:
`Solves access issues for unexported modules`
