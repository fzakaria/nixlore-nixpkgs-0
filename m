From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Tue, 06 Jan 2026 15:35:06 +0000
Message-ID: <477438.c3715158586@nixpkgs.nixlore.dev>
In-Reply-To: <477438@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#issuecomment-3715158586
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested the udev rules and now the error generated from the ui was gone! For reference, all you have to do is add to the nix config:

```
services.udev.packages = [ pkgs.librealsense ];
```
I also did an ablation test, and confirmed the issue without my change. The changes are currently adding a best-effort support for the udev rules.
