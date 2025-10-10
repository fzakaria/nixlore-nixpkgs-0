From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: quote command substitution to fix ShellCheck warning (SC2046)
Date: Fri, 10 Oct 2025 14:22:29 +0000
Message-ID: <450627.c3390433349@nixpkgs.nixlore.dev>
In-Reply-To: <450627@nixpkgs.nixlore.dev>
References: <450627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450627#issuecomment-3390433349
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copilot says:

Short answer: it silences ShellCheck SC2046, but it’s not a correct fix.

Details:
- The PR changes libvirtd.nix to quote the command substitution:
  cp -sfv "$(jq ...)" /run/${dirName}/nix-ovmf
- SC2046 warns about unquoted command substitution; adding quotes removes the warning, but it also turns the (potentially multi-line) list of filenames into a single cp argument. If jq returns multiple paths, cp will likely fail or not copy all files.

A safe fix would capture the results into an array and expand them correctly, for example:
- readarray -t files < <(jq -rs '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' "${cfg.qemu.package}"/share/qemu/firmware/*)
- cp -sfv "${files[@]}" "/run/${dirName}/nix-ovmf"
