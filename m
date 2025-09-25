From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:17:28 +0000
Message-ID: <446056.c3334685937@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334685937
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scratch that, doesn't seem to work?)

This is again because Zig's hook does not correctly (or even really try to...) [handle](https://github.com/NixOS/nixpkgs/blob/7e0bcb51b14269ba0963182c8666aa3cb645568e/pkgs/development/compilers/zig/setup-hook.sh#L14-L19) regular controls of build parallelism [like other hooks](https://github.com/NixOS/nixpkgs/blob/858310f86722b2dc0ed6b11819264e59046925ff/pkgs/by-name/ni/ninja/setup-hook.sh#L6-L15) 🫠
