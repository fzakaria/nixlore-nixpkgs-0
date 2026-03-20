From: "tolkonepiu" <tolkonepiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty-bin: fails to launch on aarch64-darwin with code signature invalid since 1.3.0
Date: Fri, 20 Mar 2026 12:50:34 +0000
Message-ID: <501200.c4097782194@nixpkgs.nixlore.dev>
In-Reply-To: <501200@nixpkgs.nixlore.dev>
References: <501200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501200#issuecomment-4097782194
X-GitHub-Login: tolkonepiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an important detail: I use nix-darwin + Home Manager, and Home Manager copies the app bundle into `~/Applications/Home Manager Apps`.

I also retested this:
- extracting the official `Ghostty.dmg` manually worked
- `nix run github:NixOS/nixpkgs/nixos-unstable#ghostty-bin` launched successfully

Given that, this does not currently look like a general `ghostty-bin` packaging issue in nixpkgs. It seems more likely that the problem appears specifically after Home Manager copies the `.app` into `~/Applications/Home Manager Apps` on the latest macOS.
