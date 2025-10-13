From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 15:33:42 +0000
Message-ID: <451074.c3398014111@nixpkgs.nixlore.dev>
In-Reply-To: <451074@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#issuecomment-3398014111
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would still feel better about having a real patch. Just less potential for things to go wrong.

how about accurately uncheck 'Legacy Netgen' with xmlstarlet (though xmlstarlet is none failing, we should keep an eye when we can remove it)
```
xmlstarlet ed -L \
  -u '//widget[@class="Gui::PrefCheckBox"][@name="ckb_legacy"]/property[@name="checked"]/bool' \
  -v false \
  src/Mod/Fem/Gui/Resources/ui/DlgSettingsNetgen.ui
```
