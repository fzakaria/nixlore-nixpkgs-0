From: "gofman" <gofman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Tue, 23 Sep 2025 01:48:54 +0000
Message-ID: <444543.c3322089652@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3322089652
X-GitHub-Login: gofman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why is it considered Wine bug? See https://man7.org/linux/man-pages/man7/inode.7.html: "Each file in a filesystem has a unique inode number". The file with different names, if not hard linked, are different files, even if happen to have identical contents at the moment (which can change anytime if file is modified, that is different from linked files, while the system probably also shouldn't hard link files on app's behalf).

The observed issue is only a particular case, the things may be broken in others (while not that frequently, depends on what Windows app is doing) if the file identification is broken.

Wine behaviour WRT loading modules here is not arbitrary, it has to identify if the file is the same, if a file is renamed and then another file was put under same name, with the same contents or not, it is considered a different module: that is Windows behaviour which Wine implements.
