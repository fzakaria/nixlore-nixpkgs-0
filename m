From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: backport electron_37 update
Date: Wed, 05 Nov 2025 16:44:50 +0000
Message-ID: <458491.c3492258420@nixpkgs.nixlore.dev>
In-Reply-To: <458491@nixpkgs.nixlore.dev>
References: <458491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458491#issuecomment-3492258420
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did my usual manual testing and all seemed well.On Nov 5, 2025, at 10:36, Sandro ***@***.***> wrote:﻿
@SuperSandro2000 approved this pull request.



In pkgs/by-name/bi/bitwarden-desktop/package.nix:
> @@ -55,6 +56,11 @@ buildNpmPackage' rec {
     ./skip-afterpack-and-aftersign.patch
     # since out arch doesn't match upstream, we'll generate and use desktop_napi.node instead of desktop_napi.${platform}-${arch}.node
     ./dont-use-platform-triple.patch
+
+    (fetchpatch2 {
+      url = "https://github.com/bitwarden/clients/commit/cd56d01894c38cf046a7e44dcacc7e0ff2aa2a37.patch?full_index=1";

Lets hope not some other patches are required to make this update work

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
