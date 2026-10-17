From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:21:00 +0000
Message-ID: <563175.rc4303443807@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303443807
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -170,6 +170,102 @@ Set this variable before running related tests.")
> [...]
> +      "\"siteData=${emacsWithPackages_siteData+x}\" "
> +      "\"wasSet=${emacsWithPackages_xdgDataDirsWasSet+x}\""))
> +    (list (if original "set=x" "set=")
> +          (concat "value=" original)
> +          "siteData="
> +          "wasSet="))))
> +
> +(ert-deftest with-packages-xdg-data-dirs-is-restored ()

Again, we should test behavior, not implementation details.  If that is not easy to test, we can restore to test `XDG_DATA_DIRS` instead.  See `ert-info ("subprocess does not see wrapper-modified EMACSNATIVELOADPATH")`.
