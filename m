From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 04:17:12 +0000
Message-ID: <534826.rc3479102100@nixpkgs.nixlore.dev>
In-Reply-To: <534826.rc3478784305@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.rc3478784305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479102100
X-GitHub-Login: philipmw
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

I somewhat reduced, and documented, this list. `writeShellScript` feels right for this because it uses shell conventions (backslash for multiline commands, `"$@"` variable expansion, etc).
