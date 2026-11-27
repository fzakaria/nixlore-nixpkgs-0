From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Fri, 27 Nov 2026 02:53:38 +0000
Message-ID: <570031.rc4715215584@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4657556632@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4657556632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4715215584
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

Nothing wrong with them in general. I deliberately kept libserial out of buildInputs in this test so that the compiler and linker flags come from libserial.pc instead. That way the test also verifies the pkg-config file itself (libdir, includedir, install location), which is what you suggested testing in the other thread. With the upstream fix applied via fetchpatch (https://github.com/crayzeewulf/libserial/pull/204), the .pc paths are correct and the roundtrip test passes.
