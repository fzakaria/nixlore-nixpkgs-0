From: "datbtw" <datbtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-with-addons fails to bundle lib/fcitx5/*.so from single-output addon packages (e.g. fcitx5-lotus)
Date: Fri, 31 Jul 2026 01:24:14 +0000
Message-ID: <546972.c5138105550@nixpkgs.nixlore.dev>
In-Reply-To: <546972@nixpkgs.nixlore.dev>
References: <546972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546972#issuecomment-5138105550
X-GitHub-Login: datbtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: identified the actual root cause with help from the fcitx5-lotus
maintainer (see: https://github.com/LotusInputMethod/fcitx5-lotus/issues/344).

The NixOS module `services.fcitx5-lotus` automatically registers the addon via
`i18n.inputMethod.fcitx5.addons = [ cfg.package ];` (using the package from its
own flake). The bug I reported was caused by me manually adding `pkgs.fcitx5-lotus`
(the nixpkgs package, apparently added very recently) to
`i18n.inputMethod.fcitx5.addons` as well, resulting in two different packages
both providing an addon named "lotus" inside the same `fcitx5-with-addons`
closure. This caused a merge conflict leading to
"Could not locate library liblotus.so".

This is not a general bug in `fcitx5-with-addons` with single-output addon
packages as I originally reported — it was caused by my own duplicate
configuration. Apologies for the false report, closing this issue.
