From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Tue, 27 Jan 2026 07:30:14 +0000
Message-ID: <481563.rc2730630919@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728809684@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728809684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2730630919
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -73,6 +74,8 @@
>    withCairo ? withX,
>    withCsrc ? true,
>    withDbus ? stdenv.hostPlatform.isLinux,
> +  # https://github.com/d12frosted/homebrew-emacs-plus
> +  withEmacsPlus ? false,

ohh, I see. Well fwiw emacs-plus is very very light change from upstream emacs: just a few patches on top of completely stock emacs, to give it access to proprietary darwin APIs which upstream didn't want to include for software liberty reasons. It's not a custom source distribution.

As far macport, I guess you can tell how much I know of it 😂 . I gravitate towards emacs-plus because of how close it is to upstream. You can always be on emacs master with it.
