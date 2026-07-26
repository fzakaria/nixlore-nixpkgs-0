From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Sun, 26 Jul 2026 20:28:28 +0000
Message-ID: <545211.c5085259596@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5085259596
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is `printf "\e]777;notify;%s;%s\e\\" "title" "body"` supposed to do? I don't notice anything running this in `Terminal.app`, which is obviously signed, nor Alacritty.

If I run wezterm from `./result/bin` I see the error, but if I run as `open -W ./result/Applications/WezTerm.app`, it seems to behave the same as Terminal (that is, nothing happens -- no error or output in either the parent or child process).

Many macos permissions issues stem from failing to run the application bundle (as opposed to running the `bin/foo` executable directly). Sometimes there are issues due to packages linking `$out/bin/binary to $out/Applications/...` instead of the other way around, but it looks like wezterm [gets this right](https://github.com/NixOS/nixpkgs/blob/298ab705fd9e13321f4551ba9b092a08306e8d49/pkgs/by-name/we/wezterm/package.nix#L124).
