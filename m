From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_onlyoffice-documentserver:_all_conversions_to_PDF_fail_?= =?utf-8?q?=E2=80=94_font=5Fselection.bin_is_not_next_to_the_x2t_binary?=
Date: Tue, 13 Oct 2026 08:32:31 +0000
Message-ID: <549280.c6141578256@nixpkgs.nixlore.dev>
In-Reply-To: <549280@nixpkgs.nixlore.dev>
References: <549280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549280#issuecomment-6141578256
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit two issues with ONLYOFFICE 9.3.1. PDF export was failing because `x2t` couldn't find `font_selection.bin`. I also had crashes when exporting presentations with SVG images to either PPTX or PDF. Fixing the font path didn't fix that second problem. This was on x86_64-linux with nixpkgs `151fa4e8ddfd`.

The font workaround described above worked for me. I set `FileConverter.converter.fontDir` to `${x2t-with-fonts-and-themes}/converter` in `production-linux.json`.

The SVG crash turned out to be a C++ runtime issue. The flags in `Common/base.pri` gave `x2t` and `libgraphics.so` their own statically linked copies of libstdc++. During regex cleanup, a vtable resolved to the copy in `x2t`, and its runtime tried to free the other copy's static classic locale. That ended with `free(): invalid size` and exit 134. Both components were built with the same GCC version.

I've put my local fix in [brsvh/infix@d44f88d](https://github.com/brsvh/infix/commit/d44f88df4563195ce139a2eecff5fc8d6c4822c9). It removes the forced `-static-libstdc++ -static-libgcc` flags across the converter components and includes the font directory workaround.

With both changes, the conversions I tried through the FHS wrapper completed successfully. It works.

I'd like to follow up with a fix PR to nixpkgs. For the font issue, I'd put `font_selection.bin` beside `x2t`, as suggested here. If anyone else is hitting either problem, could you try this fix and let me know how it goes? It'd be helpful to hear whether it works on other setups before I open the PR.
