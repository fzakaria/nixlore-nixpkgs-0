From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] pdfding: 1.9.0 -> 1.10.0
Date: Sat, 11 Jul 2026 03:23:15 +0000
Message-ID: <540436.c4942029413@nixpkgs.nixlore.dev>
In-Reply-To: <540436@nixpkgs.nixlore.dev>
References: <540436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540436#issuecomment-4942029413
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting some weird [error](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29137298140/job/86503900239#step:6:1024)

```bash
/nix/store/...-stdenv-darwin/setup: line 1778:  5547 Trace/BPT trap: 5          tailwindcss -i $out/pdfding/static/css/input.css -o $out/pdfding/static/css/tailwind.css --minify
```

I will try to debug it and mark darwin broken if I am unable to.

EDIT: It was weirder, macos is allowing this when building the package when I ssh into the runner, but when doing non-interactive build on nixpkgs-review-gha it fails everytime.

I opened a new pr for this https://github.com/NixOS/nixpkgs/pull/540619 which I will backport once merged.
