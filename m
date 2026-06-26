From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 02:20:16 +0000
Message-ID: <534826.rc3478784305@nixpkgs.nixlore.dev>
In-Reply-To: <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3478784305
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +        -XX:+UseStringDeduplication \
> +        -Djava.net.preferIPv4Stack=true \
> +        --add-exports=javafx.graphics/com.sun.javafx.scene=ALL-UNNAMED \
> +        --add-exports=javafx.controls/com.sun.javafx.scene.control=ALL-UNNAMED \
> +        --add-exports=javafx.controls/com.sun.javafx.scene.control.behavior=ALL-UNNAMED \
> +        --add-opens=javafx.controls/javafx.scene.control.skin=ALL-UNNAMED \
> +        -classpath @out@/lib/app/desktop.jar:@out@/lib/app/* \
> +        ${args} bisq.desktop.app.BisqAppMain "$@"

This is a _lot_ of launch flags, are these required for the program to function? Feels like something that should be set by the user. If there are things that are required for the program to work, the convention seems to be to use `wrapProgram` rather than `writeShellScript`
