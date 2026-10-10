From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.5 -> 0.12.6
Date: Sat, 10 Oct 2026 09:55:29 +0000
Message-ID: <572220.c6096323978@nixpkgs.nixlore.dev>
In-Reply-To: <572220@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220#issuecomment-6096323978
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the nvimpager tests: It seems that nvim now creates the log file unconditionally so we either need a writable $HOME or we set the log file path beforehand.

Suggestion:

~~~commit
commit b32664591486617ee7335ad43ca7d5462bde3892 (HEAD -> push-wttzuyrwpooq)
Author: Lucas Hoffmann <lucc@posteo.de>
Date:   Sat Oct 10 11:52:38 2026 +0200

    nvimpager: set nvim log file path for the tests

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index 433b71897ad0..1a58b0153c8b 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
     }')
   '';

+  # For the tests: Newer neovim versions seem to create the log file
+  # unconditionally.  As it would be created in $HOME we would need a
+  # writable home or we set the log file path here.
+  NVIM_LOG_FILE = "/dev/null";
+
   postFixup = ''
     patchShebangs --update --host $out/bin/nvimpager
   '';
~~~
[0001-nvimpager-set-nvim-log-file-path-for-the-tests.patch](https://github.com/user-attachments/files/33280008/0001-nvimpager-set-nvim-log-file-path-for-the-tests.patch)
