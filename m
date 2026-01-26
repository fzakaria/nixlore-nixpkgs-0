From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 14:20:10 +0000
Message-ID: <483843.rc2727795928@nixpkgs.nixlore.dev>
In-Reply-To: <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev> <483843.patch.2549b02fff44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#discussion_r2727795928
X-GitHub-Login: SuperSandro2000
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

```suggestion
    install -D -m 555 "bazel-bin/server/mozc_server"        "$out/lib/mozc/mozc_server"
    install -D -m 555 "bazel-bin/renderer/qt/mozc_renderer" "$out/lib/mozc/mozc_renderer"
    install -D -m 555 "bazel-bin/gui/tool/mozc_tool"        "$out/lib/mozc/mozc_tool"
    install -Dm555 bazel-bin/unix/emacs/mozc_emacs_helper   "$out/bin/mozc_emacs_helper"
    install -Dm444 unix/emacs/mozc.el                       "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
```
nix changes those permissions anyway afterwards, so lets make that clear already here
