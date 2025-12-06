From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacsPackages.manualPackages: update on 2025-12-06
Date: Sat, 06 Dec 2025 19:01:20 +0000
Message-ID: <468382.rc2595302439@nixpkgs.nixlore.dev>
In-Reply-To: <468382.patch.1fe23b03ce4a@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev> <468382.patch.1fe23b03ce4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382#discussion_r2595302439
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff
> @@ -0,0 +1,23 @@
> [...]
> +-	        (locate-library "notdeft-xapian.el")))))
> +-    (when (and dir (file-directory-p dir))
> +-      (cl-some (lambda (cand)
> +-                 (let ((exe (expand-file-name cand dir)))
> +-                   (when (file-executable-p exe)
> +-                     exe)))
> +-               '("notdeft-xapian" "notdeft-xapian.exe"))))
> ++(defcustom notdeft-xapian-program "notdeft-xapian"

using relative path, as the package will get added to Emacs' `exec-path` anyway
