From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 17:22:46 +0000
Message-ID: <483843.rc2728530661@nixpkgs.nixlore.dev>
In-Reply-To: <483843.rc2727795928@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev> <483843.rc2727795928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#discussion_r2728530661
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -89,20 +101,46 @@ buildBazelPackage rec {
> [...]
>  
> -    unzip bazel-bin/unix/mozc.zip -x "tmp/*" -d /
> -
> +    install -D -m 755 "bazel-bin/server/mozc_server"        "$out/lib/mozc/mozc_server"
> +    install -D -m 755 "bazel-bin/renderer/qt/mozc_renderer" "$out/lib/mozc/mozc_renderer"
> +    install -D -m 755 "bazel-bin/gui/tool/mozc_tool"        "$out/lib/mozc/mozc_tool"
> +    install -Dm755 bazel-bin/unix/emacs/mozc_emacs_helper   "$out/bin/mozc_emacs_helper"
> +    install -Dm644 unix/emacs/mozc.el                       "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"

I've made the suggested changes in the revised commit (+made stylistically consistent).

Curiously `../ibus/component/mozc.xml` was packaged with exec permissions upstream.
