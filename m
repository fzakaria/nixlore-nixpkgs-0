From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: expose extra package binaries via PATH
Date: Tue, 12 May 2026 07:14:32 +0000
Message-ID: <519232.rc3224429513@nixpkgs.nixlore.dev>
In-Reply-To: <519232.patch.7bd6dfde2fee@nixpkgs.nixlore.dev>
References: <519232@nixpkgs.nixlore.dev> <519232.patch.7bd6dfde2fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519232#discussion_r3224429513
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -180,6 +180,13 @@ runCommand (lib.appendToName "with-packages" emacs).name
>            ;; "$out/share/emacs/site-lisp" is added to load-path in wrapper.sh
>            ;; "$out/share/emacs/native-lisp" is added to native-comp-eln-load-path in wrapper.sh
>            (add-to-list 'exec-path "$out/bin")
> +          ;; Also expose extra package binaries via PATH so that subprocesses
> +          ;; which rebuild their environment from PATH (e.g. direnv/envrc) can
> +          ;; still find them. See https://github.com/purcell/envrc/issues/9
> +          (let* ((deps-bin "$out/bin")

Since none of the variables defined by the `let*` binding reference another one, we could simply use `let` here, to better signal the intent.

Take this just as a suggestion, it’s not a deal-breaker for me.
