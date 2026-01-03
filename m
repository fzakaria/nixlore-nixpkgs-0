From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sat, 03 Jan 2026 12:18:49 +0000
Message-ID: <476401.rc2658893958@nixpkgs.nixlore.dev>
In-Reply-To: <476401.patch.2bd654f9b11f@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.patch.2bd654f9b11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2658893958
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix

From the `webmacs` change, we learned that inheriting `stdenv` does make a difference on Darwin.

```suggestion
buildPythonPackage.override { inherit stdenv; } rec {
```
