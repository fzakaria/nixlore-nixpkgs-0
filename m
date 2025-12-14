From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `idmail` uses tailwind packages from `nodePackages`
Date: Sun, 14 Dec 2025 22:09:08 +0000
Message-ID: <470855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470855
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`idmail` [uses `@tailwindcss` packages that are provided by `nodePackages`](https://github.com/NixOS/nixpkgs/blob/b1657a4bfd47abe42d8cc37f6059b78ef16d695c/pkgs/by-name/id/idmail/package.nix#L17-L20). Since `nodePackages` is on it's way out (#229475) it should probably be refactored to do one of two things:

* Install its packages using a `package.json`/`package-lock.json` provided by upstream (**ideal**, since this is the Tailwind-recommended way to use Tailwind plugins)
* `@tailwindcss` packages should be repackaged outside of `nodePackages`

## Maintainer pings

@oddlama

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470855
