From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Tue, 28 Jul 2026 23:40:20 +0000
Message-ID: <546204.c5110932792@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5110932792
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AchmadFathoni Good question. In theory yes.

We have some NixOS tests for Firefox that OCR the screen - those would probably fail in this scenario because OCR check would [expect](https://github.com/NixOS/nixpkgs/blob/59d6bf37909291060f21005fada8cbe9fcdab66c/nixos/tests/firefox_decrypt.nix#L54) particular text on the screen - which, as I understood, was not shown at all. The problem is, those tests are all [X11 based](https://github.com/NixOS/nixpkgs/blob/59d6bf37909291060f21005fada8cbe9fcdab66c/nixos/tests/firefox_decrypt.nix#L12) - which was not affected here. We could probably expand the test suite to cover both Wayland and X11. Someone gotta do the work.
