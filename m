From: "ruhilmansi" <ruhilmansi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: fails to load fonts
Date: Sat, 14 Mar 2026 17:42:17 +0000
Message-ID: <499854.c4060961821@nixpkgs.nixlore.dev>
In-Reply-To: <499854@nixpkgs.nixlore.dev>
References: <499854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499854#issuecomment-4060961821
X-GitHub-Login: ruhilmansi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i would like to work on this issue. 

- i'm comfortable with python (calibre is python based) and debugging issues around system libraries like fontconfig
- i have already gone through the NixOS contribution docs and i'm familiar with the nixpkgs workflow (branches, nixpkgs checkout, nix build, nix flake check, opening PRs etc.)
​- i'm currently preparing a small test change/PR related to calibre or fonts in nixpkgs to demonstrate that my setup and development workflow are ready

initial plan:
- reproduce the issue on NixOS 25.11 using the commands from the report and confirm that ebook convert fails for DejaVu Serif but works for other fonts like Liberation Serif
​- investigate calibre/utils/fonts/scanner.py (especially the find_library usage) and how it interacts with NixOS fontconfig setup and font paths
- prototype a fix in a local overlay (either via patching scanner.py or adjusting the wrapper/env for calibre) then open a draft PR

once the approach is agreed, polish the implementation, add tests (eg a simple NixOS test that runs ebook convert with dejavu_fonts installed) and update documentation if needed

i’d be happy to take it on and keep you updated in this issue with my progress. thanks!
